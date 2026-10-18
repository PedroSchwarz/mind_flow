import 'package:ai_app/features/question/data/exceptions/question_exception.dart';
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
  Future<String> generateAnswer(String question) async {
    final GenerateResponseHelper<dynamic> response;
    try {
      response = await _genkit.generate(
        model: googleAI.gemini(_model),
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
}
