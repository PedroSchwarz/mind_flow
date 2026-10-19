import 'dart:math';

import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:http/http.dart' as http;
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/stores/conversations_store.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/study/data/models/quiz.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:rxdart/rxdart.dart';
import 'package:uuid/uuid.dart';

/// Called with the answer generated so far, every time it grows.
typedef PartialAnswerCallback = void Function(String answer);

/// Answers questions with Gemini and keeps the exchanges on the device: the
/// database is the source of truth and the UI follows it through
/// [watchRecent].
class ConversationRepository {
  ConversationRepository({
    required Genkit genkit,
    required ConversationsStore store,
    String model = defaultModel,
    Uuid uuid = const Uuid(),
    DateTime Function()? clock,
    Random? random,
  }) : _genkit = genkit,
       _store = store,
       _model = model,
       _uuid = uuid,
       _clock = clock ?? DateTime.now,
       _random = random ?? Random();

  static const String defaultModel = 'gemini-3.8-flash';
  static const int recentLimit = 5;
  static const int quizLength = 5;

  // Gemini finish reasons (lowercased by the plugin) that mean the answer was
  // withheld rather than completed.
  static const Set<String> _blockedFinishReasons = {
    'blocked',
    'safety',
    'recitation',
    'blocklist',
    'prohibited_content',
    'spii',
  };

  final Genkit _genkit;
  final ConversationsStore _store;
  final String _model;
  final Uuid _uuid;
  final DateTime Function() _clock;

  /// Shuffles quiz options, so the right one isn't always in the same place.
  final Random _random;

  /// Throws a [QuestionException] when the answer can't be generated.
  ///
  /// When [interest] is set, the conversation is about that topic. With a
  /// [level] the answer is a lesson at that level; without one it's a quick,
  /// direct answer. [onPartial] follows the answer while it's written.
  Future<String> generateAnswer(
    String question, {
    UserInterest? interest,
    LearningLevel? level,
    PartialAnswerCallback? onPartial,
  }) {
    return _generate(
      prompt: question,
      interest: interest,
      level: level,
      onPartial: onPartial,
    );
  }

  /// Emits the conversation with its follow-ups right away, then again after
  /// every change. Emits `null` once the conversation is deleted.
  Stream<ConversationThread?> watchThread(String conversationId) {
    return Rx.combineLatest2(
      _store.watchConversation(conversationId),
      _store.watchMessages(conversationId),
      (Conversation? conversation, List<ConversationMessage> replies) =>
          conversation == null
          ? null
          : ConversationThread(conversation: conversation, replies: replies),
    );
  }

  /// Sends [text] with the whole thread as context and stores the exchange.
  /// [onPartial] follows the answer while it's written.
  ///
  /// Returns the thread including the new messages. Nothing is stored when
  /// the answer fails: throws a [QuestionException].
  Future<ConversationThread> reply(
    String conversationId,
    String text, {
    PartialAnswerCallback? onPartial,
  }) async {
    final ConversationThread? thread = await watchThread(conversationId).first;
    if (thread == null) {
      throw QuestionException(
        QuestionFailure.unknown,
        cause: 'Conversation $conversationId no longer exists',
      );
    }

    final question = ConversationMessage(
      id: _uuid.v4(),
      role: MessageRole.user,
      text: text.trim(),
      createdAt: _clock(),
    );
    final String answer = await _generate(
      history: [
        for (final ConversationMessage message in thread.messages)
          Message(
            role: switch (message.role) {
              MessageRole.user => Role.user,
              MessageRole.model => Role.model,
            },
            content: [TextPart(text: message.text)],
          ),
      ],
      prompt: question.text,
      interest: thread.conversation.interest,
      level: thread.conversation.level,
      onPartial: onPartial,
    );
    final reply = ConversationMessage(
      id: _uuid.v4(),
      role: MessageRole.model,
      text: answer,
      createdAt: _clock(),
    );

    await _store.insertMessages(conversationId, [question, reply]);
    return thread.copyWith(replies: [...thread.replies, question, reply]);
  }

  /// Writes study notes for the conversation's latest answer, stores them
  /// with it and returns them.
  ///
  /// Throws a [QuestionException] when they can't be generated.
  Future<AnswerInsights> addInsights(String conversationId) async {
    final ConversationThread? thread = await watchThread(conversationId).first;
    if (thread == null) {
      throw QuestionException(
        QuestionFailure.unknown,
        cause: 'Conversation $conversationId no longer exists',
      );
    }

    final GenerateResponseHelper<AnswerInsights> response = await _call(
      () => _genkit.generate(
        model: googleAI.gemini(_model),
        system: _insightsPrompt,
        prompt:
            'Question:\n${thread.latestQuestion}\n\n'
            'Answer:\n${thread.latestAnswer}',
        outputSchema: AnswerInsights.schema,
        outputConstrained: true,
        use: [retry(maxRetries: 3)],
      ),
    );
    final AnswerInsights? output = response.output;
    if (output == null || output.takeaways.isEmpty) {
      throw const QuestionException(QuestionFailure.emptyAnswer);
    }
    final insights = AnswerInsights(
      takeaways: output.takeaways.take(5).toList(),
      followUps: output.followUps.take(3).toList(),
      diagram: output.diagram?.sanitized(),
    );

    final ConversationMessage? answer = thread.replies.lastOrNull;
    if (answer == null) {
      await _store.updateInsights(conversationId, insights);
    } else {
      await _store.updateMessageInsights(answer.id, insights);
    }
    return insights;
  }

  /// Up to [quizLength] multiple-choice questions on the whole thread, at
  /// the conversation's level.
  ///
  /// Throws a [QuestionException] when they can't be generated.
  Future<Quiz> generateQuiz(String conversationId) async {
    final ConversationThread? thread = await watchThread(conversationId).first;
    if (thread == null) {
      throw QuestionException(
        QuestionFailure.unknown,
        cause: 'Conversation $conversationId no longer exists',
      );
    }

    final GenerateResponseHelper<Quiz> response = await _call(
      () => _genkit.generate(
        model: googleAI.gemini(_model),
        system: _quizPrompt(thread.conversation.level),
        prompt: thread.messages.map(_transcriptLine).join('\n\n'),
        outputSchema: Quiz.schema,
        outputConstrained: true,
        use: [retry(maxRetries: 3)],
      ),
    );
    final List<QuizQuestion> questions = [
      for (final QuizQuestion question
          in response.output?.questions ?? const <QuizQuestion>[])
        if (question.isValid) _shuffled(question),
    ].take(quizLength).toList();
    if (questions.isEmpty) {
      throw const QuestionException(QuestionFailure.emptyAnswer);
    }
    return Quiz(questions: questions);
  }

  static String _transcriptLine(ConversationMessage message) {
    final String speaker = switch (message.role) {
      MessageRole.user => 'Learner',
      MessageRole.model => 'Answer',
    };
    return '$speaker:\n${message.text}';
  }

  QuizQuestion _shuffled(QuizQuestion question) {
    final List<String> options = [...question.options]..shuffle(_random);
    return question.copyWith(
      options: options,
      correctIndex: options.indexOf(question.correctAnswer),
    );
  }

  Future<String> _generate({
    required String prompt,
    required UserInterest? interest,
    required LearningLevel? level,
    List<Message>? history,
    PartialAnswerCallback? onPartial,
  }) async {
    final GenerateResponseHelper<dynamic> response = await _call(
      () => _genkit.generate(
        model: googleAI.gemini(_model),
        system: _systemPrompt(interest, level),
        messages: history,
        prompt: prompt,
        use: [retry(maxRetries: 3)],
        onChunk: onPartial == null
            ? null
            : (chunk) => onPartial(chunk.accumulatedText),
      ),
    );

    if (_blockedFinishReasons.contains(response.finishReason?.value)) {
      throw QuestionException(
        QuestionFailure.blocked,
        cause: response.finishReason?.value,
      );
    }

    final String answer = response.text.trim();
    if (answer.isEmpty) {
      throw const QuestionException(QuestionFailure.emptyAnswer);
    }
    return answer;
  }

  /// Runs a model call, turning its errors into [QuestionException]s.
  static Future<T> _call<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on GenkitException catch (e, st) {
      Error.throwWithStackTrace(QuestionException.fromGenkit(e), st);
    } on http.ClientException catch (e, st) {
      Error.throwWithStackTrace(
        QuestionException(QuestionFailure.network, cause: e),
        st,
      );
    }
  }

  /// Emits the latest [recentLimit] conversations right away, then again
  /// after every change. All interests when [interest] is `null`.
  Stream<List<Conversation>> watchRecent({UserInterest? interest}) {
    return _store.watchRecent(limit: recentLimit, interest: interest);
  }

  /// Emits every conversation, most recently active first, right away and
  /// then after every change (including follow-ups). All interests when
  /// [interest] is `null`.
  Stream<List<ConversationSummary>> watchAll({UserInterest? interest}) {
    return _store.watchSummaries(interest: interest);
  }

  /// Every lesson, most recently active first, right away and then after
  /// every change.
  Stream<List<ConversationSummary>> watchLessons() {
    return _store.watchSummaries(lessonsOnly: true);
  }

  /// A [level] makes it a lesson.
  Future<Conversation> save({
    required String question,
    required String answer,
    UserInterest? interest,
    LearningLevel? level,
  }) async {
    final conversation = Conversation(
      id: _uuid.v4(),
      interest: interest,
      question: question,
      answer: answer,
      createdAt: _clock(),
      level: level,
    );
    await _store.insert(conversation);
    return conversation;
  }

  /// How many conversations are stored, right away and after every change.
  Stream<int> watchCount() => _store.watchCount();

  Future<void> delete(String id) => _store.delete(id);

  /// Deletes every conversation with its follow-ups.
  Future<void> clear() => _store.clear();

  static const String _insightsPrompt =
      'You write study notes for a learner. From the question and answer, '
      'give 3 to 5 key takeaways (one short sentence each, the facts or '
      'ideas worth remembering) and 3 follow-up questions the learner could '
      'ask next to go deeper, each under 80 characters and written as the '
      'learner would ask them. When the answer explains a process, a cycle '
      'or how something breaks down into parts, also give a diagram of it '
      'with short labels; leave it out when a diagram would only repeat the '
      'text. Use the language of the question.';

  static String _quizPrompt(LearningLevel? level) {
    final String audience = level == null ? 'the learner' : _audience(level);
    return 'You write quizzes that check what a learner understood from a '
        'conversation. Write $quizLength multiple-choice questions for '
        '$audience about the most important ideas in it, from recall to '
        'applying them. Each has four plausible options with exactly one '
        'correct, and a one-sentence explanation of why. Use the language of '
        'the conversation.';
  }

  static const String _formatting =
      'Format with Markdown (short paragraphs, lists, bold key terms) when '
      'it helps. Answer in the language of the question. If you are not sure '
      'about something, say so instead of guessing.';

  static String _systemPrompt(UserInterest? interest, LearningLevel? level) {
    final String role = switch (level) {
      null =>
        'You answer questions in a learning app. Be clear, accurate and '
            'brief: lead with the direct answer, then add only the context '
            'that helps understand it.',
      _ =>
        'You are a patient tutor in a learning app, teaching '
            '${_audience(level)}. Explain step by step, build on what the '
            'learner already knows, use a concrete example or analogy, and '
            'end with one short question that checks their understanding.',
    };
    final topic = interest == null
        ? ''
        : ' The conversation is about ${interest.name}: answer from the '
              'perspective of this topic.';
    return '$role$topic $_formatting';
  }

  static String _audience(LearningLevel level) {
    return switch (level) {
      .beginner =>
        'a beginner: use plain words, explain any term you need, and avoid '
            'jargon',
      .student =>
        'a student with some background: introduce the proper terms and '
            'the reasoning behind them',
      .expert =>
        'an expert: be precise and technical, cover nuances and trade-offs, '
            'and skip the basics',
    };
  }
}
