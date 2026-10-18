import 'package:ai_app/features/conversation/data/exceptions/question_exception.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/conversation/data/models/conversation_message.dart';
import 'package:ai_app/features/conversation/data/models/conversation_summary.dart';
import 'package:ai_app/features/conversation/data/models/conversation_thread.dart';
import 'package:ai_app/features/conversation/data/stores/conversations_store.dart';
import 'package:ai_app/features/conversation/domain/enums/message_role.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:http/http.dart' as http;
import 'package:rxdart/rxdart.dart';
import 'package:uuid/uuid.dart';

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
  }) : _genkit = genkit,
       _store = store,
       _model = model,
       _uuid = uuid,
       _clock = clock ?? DateTime.now;

  static const String defaultModel = 'gemini-3.8-flash';
  static const int recentLimit = 5;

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

  /// Throws a [QuestionException] when the answer can't be generated.
  ///
  /// When [interest] is set, the conversation is about that topic.
  Future<String> generateAnswer(String question, {UserInterest? interest}) {
    return _generate(prompt: question, interest: interest);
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
  ///
  /// Returns the thread including the new messages. Nothing is stored when
  /// the answer fails: throws a [QuestionException].
  Future<ConversationThread> reply(String conversationId, String text) async {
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

  Future<String> _generate({
    required String prompt,
    required UserInterest? interest,
    List<Message>? history,
  }) async {
    final GenerateResponseHelper<dynamic> response;
    try {
      response = await _genkit.generate(
        model: googleAI.gemini(_model),
        system: _systemPrompt(interest),
        messages: history,
        prompt: prompt,
        use: [retry(maxRetries: 3)],
      );
    } on GenkitException catch (e, st) {
      Error.throwWithStackTrace(QuestionException.fromGenkit(e), st);
    } on http.ClientException catch (e, st) {
      Error.throwWithStackTrace(
        QuestionException(QuestionFailure.network, cause: e),
        st,
      );
    }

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
    return _store.watchRecent(limit: recentLimit, interest: interest);
  }

  /// Emits every conversation, most recently active first, right away and
  /// then after every change (including follow-ups). All interests when
  /// [interest] is `null`.
  Stream<List<ConversationSummary>> watchAll({UserInterest? interest}) {
    return _store.watchSummaries(interest: interest);
  }

  Future<Conversation> save({
    required String question,
    required String answer,
    UserInterest? interest,
  }) async {
    final conversation = Conversation(
      id: _uuid.v4(),
      interest: interest,
      question: question,
      answer: answer,
      createdAt: _clock(),
    );
    await _store.insert(conversation);
    return conversation;
  }

  /// How many conversations are stored, right away and after every change.
  Stream<int> watchCount() => _store.watchCount();

  Future<void> delete(String id) => _store.delete(id);

  /// Deletes every conversation with its follow-ups.
  Future<void> clear() => _store.clear();

  static String? _systemPrompt(UserInterest? interest) {
    if (interest == null) return null;
    return 'You are having a conversation about ${interest.name}. '
        'Answer from the perspective of this topic.';
  }
}
