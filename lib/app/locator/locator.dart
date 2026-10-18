import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:ai_app/features/question/data/repositories/question_repository.dart';
import 'package:ai_app/features/splash/presentation/bloc/splash_cubit.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:get_it/get_it.dart';

final GetIt locator = GetIt.instance;

Future<void> configureDependencies() async {
  final String geminiApiKey = dotenv.maybeGet('GEMINI_API_KEY')?.trim() ?? '';
  if (geminiApiKey.isEmpty) {
    throw StateError(
      'GEMINI_API_KEY is missing. Copy .env.example to .env and set it.',
    );
  }
  final String? geminiModel = dotenv.maybeGet('GEMINI_MODEL')?.trim();

  final genkit = Genkit(
    plugins: [
      googleAI(apiKey: geminiApiKey),
      RetryPlugin(),
    ],
    // Prompts are not loaded from disk on mobile.
    promptDir: null,
  );

  locator
    ..registerLazySingleton<QuestionRepository>(() {
      return QuestionRepository(
        genkit: genkit,
        model: geminiModel == null || geminiModel.isEmpty
            ? QuestionRepository.defaultModel
            : geminiModel,
      );
    })
    ..registerFactory<SplashCubit>(() {
      return SplashCubit();
    })
    ..registerFactory<OnboardingCubit>(() {
      return OnboardingCubit();
    })
    ..registerFactory<HomeCubit>(() {
      return HomeCubit(questionRepository: locator<QuestionRepository>());
    });
}
