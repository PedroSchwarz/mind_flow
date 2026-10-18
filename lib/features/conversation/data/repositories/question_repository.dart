import 'package:ai_app/features/conversation/data/exceptions/question_exception.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:http/http.dart' as http;

class QuestionRepository {
  const QuestionRepository({
    required Genkit genkit,
    String model = defaultModel,
  }) : _genkit = genkit,
       _model = model;

  static const String defaultModel = 'gemini-3.8-flash';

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
  final String _model;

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

  static String? _systemPrompt(UserInterest? interest) {
    if (interest == null) return null;
    return 'You are having a conversation about ${interest.name}. '
        'Answer from the perspective of this topic.';
  }
}
