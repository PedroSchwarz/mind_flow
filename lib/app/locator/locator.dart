import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/features/question/data/repositories/question_repository.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:get_it/get_it.dart';

final GetIt locator = GetIt.instance;

Future<void> configureDependencies() async {
  final String? geminiApiKey = dotenv.maybeGet('GEMINI_API_KEY');
  final genkit = Genkit(plugins: [googleAI(apiKey: geminiApiKey)]);

  locator
    ..registerLazySingleton<QuestionRepository>(() {
      return QuestionRepository(genkit: genkit);
    })
    ..registerFactory<HomeCubit>(() {
      return HomeCubit(questionRepository: locator<QuestionRepository>());
    });
}
