import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';

class QuestionRepository {
  const QuestionRepository({required Genkit genkit}) : _genkit = genkit;

  final Genkit _genkit;

  Future<String> generateAnswer(String question) async {
    final GenerateResponseHelper<dynamic> answer = await _genkit.generate(
      model: googleAI.gemini('gemini-3.8-flash'),
      prompt: question,
    );

    return answer.text;
  }
}
