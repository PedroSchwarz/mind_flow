import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:math' hide log;

import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/stores/conversations_store.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/conversation/domain/speech/speak_links.dart';
import 'package:mindflow/features/study/data/models/quiz.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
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
    Duration deleteDelay = undoWindow,
    TopicCatalog Function()? topics,
  }) : _genkit = genkit,
       _store = store,
       _model = model,
       _uuid = uuid,
       _clock = clock ?? DateTime.now,
       _random = random ?? Random(),
       _deleteDelay = deleteDelay,
       _topics = topics ?? (() => const TopicCatalog());

  static const String defaultModel = 'gemini-3.8-flash';
  static const int recentLimit = 5;
  static const int quizLength = 5;

  /// Spoken questions in a quiz on a lesson practicing a language: a few,
  /// so a misheard answer can't sink the score.
  static const int maxSpokenQuestions = 2;

  /// How long a deleted conversation can be brought back.
  static const Duration undoWindow = Duration(seconds: 5);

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

  /// How long [deleteLater] waits: [undoWindow], shorter in tests.
  final Duration _deleteDelay;

  /// The current topics, to name the learner's own to the model.
  final TopicCatalog Function() _topics;

  /// Conversations deleted but still in their [undoWindow]: hidden from
  /// every list, deleted when their timer fires.
  final BehaviorSubject<Set<String>> _pendingDeletes = BehaviorSubject.seeded(
    const {},
  );
  final Map<String, Timer> _deleteTimers = {};

  /// Throws a [QuestionException] when the answer can't be generated.
  ///
  /// When [interest] is set, the conversation is about that topic. With a
  /// [level] the answer is a lesson at that level; without one it's a quick,
  /// direct answer. [curriculum] places a lesson within a learning path.
  /// With [practiceLanguage], phrases in it are marked to be heard and said.
  /// With [attachment], the answer works from it. [onPartial] follows the
  /// answer while it's written.
  Future<String> generateAnswer(
    String question, {
    UserInterest? interest,
    LearningLevel? level,
    String? curriculum,
    PracticeLanguage? practiceLanguage,
    Attachment? attachment,
    PartialAnswerCallback? onPartial,
  }) {
    return _generate(
      prompt: question,
      interest: interest,
      level: level,
      curriculum: curriculum,
      practiceLanguage: practiceLanguage,
      attachment: attachment,
      onPartial: onPartial,
    );
  }

  /// Names what [attachment] is about, as a question or lesson topic: a
  /// short title in its language. For an attachment sent with nothing typed.
  ///
  /// Throws a [QuestionException] when it can't.
  Future<String> nameAttachment(Attachment attachment) async {
    final GenerateResponseHelper<dynamic> response = await guardModelCall(
      () => _genkit.generate(
        model: googleAI.gemini(_model),
        system: _attachmentTopicPrompt(attachment.language),
        promptParts: [_mediaPart(attachment)],
        use: [retry(maxRetries: 3)],
      ),
    );
    if (_blockedFinishReasons.contains(response.finishReason?.value)) {
      throw QuestionException(
        QuestionFailure.blocked,
        cause: response.finishReason?.value,
      );
    }
    // One line, without the quotes or the full stop a model may add.
    final String topic = response.text
        .split('\n')
        .first
        .replaceAll(RegExp(r'^[\s"“”*#]+|[\s"“”*.]+$'), '');
    if (topic.isEmpty) {
      throw const QuestionException(QuestionFailure.emptyAnswer);
    }
    return topic;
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
  /// [attachment] goes with [text] only: the stored question is the text.
  /// [onPartial] follows the answer while it's written.
  ///
  /// Returns the thread including the new messages. Nothing is stored when
  /// the answer fails: throws a [QuestionException].
  Future<ConversationThread> reply(
    String conversationId,
    String text, {
    Attachment? attachment,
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
      practiceLanguage: thread.conversation.practiceLanguage,
      attachment: attachment,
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

    final GenerateResponseHelper<AnswerInsights> response =
        await guardModelCall(
          () => _genkit.generate(
            model: googleAI.gemini(_model),
            system: _insightsPrompt,
            prompt:
                'Question:\n${thread.latestQuestion}\n\n'
                'Answer:\n${withoutSpeakLinks(thread.latestAnswer)}',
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
  /// the conversation's level. For a lesson practicing a language, up to
  /// [maxSpokenQuestions] of them are answered aloud, and explanations mark
  /// its phrases to hear and say.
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

    final PracticeLanguage? language = thread.conversation.practiceLanguage;
    final GenerateResponseHelper<Quiz> response = await guardModelCall(
      () => _genkit.generate(
        model: googleAI.gemini(_model),
        system: [
          _quizPrompt(thread.conversation.level),
          if (language != null) _spokenQuizPrompt(language),
        ].join(' '),
        prompt: thread.messages
            .map((message) => _transcriptLine(message, language: language))
            .join('\n\n'),
        outputSchema: Quiz.schema,
        outputConstrained: true,
        use: [retry(maxRetries: 3)],
      ),
    );
    var spoken = 0;
    final List<QuizQuestion> questions = [
      for (final QuizQuestion question
          in response.output?.questions ?? const <QuizQuestion>[])
        if (_cleaned(question, language) case final cleaned
            when cleaned.isValid)
          _shuffled(
            cleaned.copyWith(
              isSpoken: cleaned.isSpoken && spoken++ < maxSpokenQuestions,
            ),
          ),
    ].take(quizLength).toList();
    if (questions.isEmpty) {
      throw const QuestionException(QuestionFailure.emptyAnswer);
    }
    return Quiz(questions: questions, practiceLanguage: language);
  }

  /// Options are tapped and spoken answers compared as plain text, so only
  /// explanations keep phrases marked to be spoken, and only in a lesson
  /// practicing a [language].
  static QuizQuestion _cleaned(
    QuizQuestion question,
    PracticeLanguage? language,
  ) {
    return question.copyWith(
      question: withoutSpeakLinks(question.question).trim(),
      options: [
        for (final String option in question.options)
          withoutSpeakLinks(option).trim(),
      ],
      explanation: language == null
          ? withoutSpeakLinks(question.explanation)
          : question.explanation,
      isSpoken: language != null && question.isSpoken,
    );
  }

  /// Phrases stay marked in a lesson practicing a [language], so the model
  /// sees which ones to ask about.
  static String _transcriptLine(
    ConversationMessage message, {
    PracticeLanguage? language,
  }) {
    final String speaker = switch (message.role) {
      MessageRole.user => 'Learner',
      MessageRole.model => 'Answer',
    };
    final String text = language == null
        ? withoutSpeakLinks(message.text)
        : message.text;
    return '$speaker:\n$text';
  }

  QuizQuestion _shuffled(QuizQuestion question) {
    final List<String> options = [...question.options]..shuffle(_random);
    return question.copyWith(
      options: options,
      correctIndex: options.indexOf(question.correctAnswer),
    );
  }

  /// Explains [phrase] as it's used in [passage], briefly, for the
  /// learner at [level]. [onPartial] follows the explanation while it's
  /// written.
  ///
  /// Throws a [QuestionException] when it can't be generated.
  Future<String> explain(
    String phrase, {
    required String passage,
    LearningLevel? level,
    UserInterest? interest,
    PartialAnswerCallback? onPartial,
  }) {
    return _generate(
      system: _explainPrompt(level),
      prompt: 'Passage:\n$passage\n\nSelected: ${phrase.trim()}',
      interest: interest,
      level: level,
      onPartial: onPartial,
    );
  }

  /// [system] replaces the usual answer instructions.
  Future<String> _generate({
    required String prompt,
    required UserInterest? interest,
    required LearningLevel? level,
    String? system,
    String? curriculum,
    PracticeLanguage? practiceLanguage,
    Attachment? attachment,
    List<Message>? history,
    PartialAnswerCallback? onPartial,
  }) async {
    final GenerateResponseHelper<dynamic> response = await guardModelCall(
      () => _genkit.generate(
        model: googleAI.gemini(_model),
        system:
            system ??
            [
              _systemPrompt(
                interest == null ? null : _topics().promptName(interest),
                level,
              ),
              ?curriculum,
              if (practiceLanguage != null) _practicePrompt(practiceLanguage),
              if (attachment != null) _attachmentPrompt,
            ].join(' '),
        messages: history,
        prompt: attachment == null ? prompt : null,
        promptParts: attachment == null
            ? null
            : [TextPart(text: prompt), _mediaPart(attachment)],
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

  /// Emits the latest [recentLimit] conversations right away, then again
  /// after every change. All interests when [interest] is `null`.
  Stream<List<Conversation>> watchRecent({UserInterest? interest}) {
    return _withoutPendingDeletes(
      _store.watchRecent(limit: recentLimit, interest: interest),
      (conversation) => conversation.id,
    );
  }

  /// Emits every conversation, most recently active first, right away and
  /// then after every change (including follow-ups). All interests when
  /// [interest] is `null`.
  Stream<List<ConversationSummary>> watchAll({UserInterest? interest}) {
    return _withoutPendingDeletes(
      _store.watchSummaries(interest: interest),
      (summary) => summary.conversation.id,
    );
  }

  /// Every lesson, most recently active first, right away and then after
  /// every change.
  Stream<List<ConversationSummary>> watchLessons() {
    return _withoutPendingDeletes(
      _store.watchSummaries(lessonsOnly: true),
      (summary) => summary.conversation.id,
    );
  }

  /// A [level] makes it a lesson.
  Future<Conversation> save({
    required String question,
    required String answer,
    UserInterest? interest,
    LearningLevel? level,
    PracticeLanguage? practiceLanguage,
  }) async {
    final conversation = Conversation(
      id: _uuid.v4(),
      interest: interest,
      question: question,
      answer: answer,
      createdAt: _clock(),
      level: level,
      practiceLanguage: practiceLanguage,
    );
    await _store.insert(conversation);
    return conversation;
  }

  /// How many conversations are stored, right away and after every change.
  Stream<int> watchCount() => _store.watchCount();

  Future<void> delete(String id) => _store.delete(id);

  /// Hides conversation [id] from every list now and deletes it once the
  /// [undoWindow] passes, unless [undoDelete] brings it back first. The
  /// timer lives here, not in a page, so leaving the page still deletes it.
  void deleteLater(String id) {
    _deleteTimers.remove(id)?.cancel();
    _pendingDeletes.add({..._pendingDeletes.value, id});
    _deleteTimers[id] = Timer(_deleteDelay, () => unawaited(_deleteNow(id)));
  }

  /// Brings back conversation [id] while it's waiting to be deleted.
  void undoDelete(String id) {
    _deleteTimers.remove(id)?.cancel();
    _showAgain(id);
  }

  Future<void> _deleteNow(String id) async {
    _deleteTimers.remove(id);
    try {
      await _store.delete(id);
    } on Object catch (e, st) {
      log(
        'Could not delete conversation $id',
        error: e,
        stackTrace: st,
        name: 'ConversationRepository',
      );
    } finally {
      // After the delete, so the row doesn't flash back in between. On
      // failure it comes back, since it's still stored.
      _showAgain(id);
    }
  }

  void _showAgain(String id) {
    if (!_pendingDeletes.value.contains(id)) return;
    _pendingDeletes.add({..._pendingDeletes.value}..remove(id));
  }

  Stream<List<T>> _withoutPendingDeletes<T>(
    Stream<List<T>> rows,
    String Function(T row) idOf,
  ) {
    return Rx.combineLatest2(
      rows,
      _pendingDeletes,
      (List<T> rows, Set<String> pending) => pending.isEmpty
          ? rows
          : [
              for (final T row in rows)
                if (!pending.contains(idOf(row))) row,
            ],
    );
  }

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

  static String _explainPrompt(LearningLevel? level) {
    final String audience = level?.audience ?? 'the learner';
    return 'A learner selected part of a passage they are reading in a '
        'learning app and wants it explained. In 2 or 3 short sentences, '
        'say what it means as used in that passage, for $audience. Add a '
        'quick example only if it makes it clearer. No headings or lists. '
        'Use the language of the passage.';
  }

  static String _quizPrompt(LearningLevel? level) {
    final String audience = level?.audience ?? 'the learner';
    return 'You write quizzes that check what a learner understood from a '
        'conversation. Write $quizLength multiple-choice questions for '
        '$audience about the most important ideas in it, from recall to '
        'applying them. Each has four plausible options with exactly one '
        'correct, and a one-sentence explanation of why. Use the language of '
        'the conversation.';
  }

  static String _spokenQuizPrompt(PracticeLanguage language) {
    final String name = language.nativeName;
    return 'The learner is practicing speaking $name. Make 1 or 2 of the '
        'questions spoken, setting spoken to true: ask how to say something '
        'from the conversation in $name, without giving the phrase away, '
        'and make the correct option that phrase in $name, so the learner '
        'answers by saying it aloud. Write questions and options as plain '
        'text; in explanations, write $name phrases as [phrase](speak:). '
        'Spell every word with its own letters and accents (ü, ß, ç, ã), '
        'never transliterated.';
  }

  static String _practicePrompt(PracticeLanguage language) {
    return 'The learner is learning to understand and speak '
        '${language.nativeName} (${language.tag}). Explain in the language '
        'of the question, and write every ${language.nativeName} word, '
        'phrase or sentence the learner should hear or say as a Markdown '
        'link to speak:, like [phrase](speak:), so the app can read it '
        'aloud. One phrase or sentence per link, only text in '
        '${language.nativeName} inside it, and translations or notes '
        'outside it. Include a few short phrases to practice saying aloud.';
  }

  static MediaPart _mediaPart(Attachment attachment) => MediaPart(
    media: Media(
      contentType: attachment.mimeType,
      url:
          'data:${attachment.mimeType};base64,'
          '${base64Encode(attachment.bytes)}',
    ),
  );

  static String _attachmentTopicPrompt(String language) =>
      'A learner sent this photo or document to learn about it. Name it as '
      'a topic: a short title of at most 8 words, in the language '
      '$language. For a page, a diagram, an exercise, a sign or a '
      'document, name its subject; for an object, a place or a living '
      'thing, name what it is. Reply with the title only.';

  static const String _attachmentPrompt =
      'The learner attached a photo or document: work from it. Say briefly '
      'what it shows or covers, then answer from it; for a page, an '
      "exercise or a document, explain what it's about rather than only "
      'repeating it, and focus on what the learner asked. If part of it '
      "can't be read, say so.";

  static const String _formatting =
      'Format with Markdown (short paragraphs, lists, bold key terms) when '
      'it helps. Write formulas and symbols as plain text or Unicode (Na⁺, '
      'x², √2), never LaTeX: it is shown as is. Answer in the language of '
      'the question. If you are not sure about something, say so instead of '
      'guessing.';

  /// [topic] is the conversation's topic as the model is told about it.
  static String _systemPrompt(String? topic, LearningLevel? level) {
    final String role = switch (level) {
      null =>
        'You answer questions in a learning app. Be clear, accurate and '
            'brief: lead with the direct answer, then add only the context '
            'that helps understand it.',
      _ =>
        'You are a patient tutor in a learning app, teaching '
            '${level.audience}. Explain step by step, build on what the '
            'learner already knows, use a concrete example or analogy, and '
            'end with one short question that checks their understanding.',
    };
    final about = topic == null
        ? ''
        : ' The conversation is about $topic: answer from the perspective '
              'of this topic.';
    return '$role$about $_formatting';
  }
}
