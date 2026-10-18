import 'package:ai_app/features/conversation/data/exceptions/question_exception.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/conversation/data/stores/conversations_store.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:http/http.dart' as http;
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
  Future<String> generateAnswer(
    String question, {
    UserInterest? interest,
  }) async {
    final GenerateResponseHelper<dynamic> response;
    try {
      response = await _genkit.generate(
        model: googleAI.gemini(_model),
        system: _systemPrompt(interest),
        prompt: question,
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

  Future<void> delete(String id) => _store.delete(id);

  Future<void> clear() => _store.clear();

  static String? _systemPrompt(UserInterest? interest) {
    if (interest == null) return null;
    return 'You are having a conversation about ${interest.name}. '
        'Answer from the perspective of this topic.';
  }
}
