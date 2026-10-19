import 'package:ai_app/app/database/app_database.dart';
import 'package:ai_app/app/storage/secure_storage.dart';
import 'package:ai_app/features/conversation/data/repositories/conversation_repository.dart';
import 'package:ai_app/features/conversation/data/stores/conversations_store.dart';
import 'package:ai_app/features/conversation/presentation/bloc/conversation_thread_cubit.dart';
import 'package:ai_app/features/history/presentation/bloc/history_cubit.dart';
import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/features/learn/presentation/bloc/learn_cubit.dart';
import 'package:ai_app/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:ai_app/features/profile/presentation/bloc/account_cubit.dart';
import 'package:ai_app/features/profile/presentation/bloc/edit_interests_cubit.dart';
import 'package:ai_app/features/profile/presentation/bloc/edit_username_cubit.dart';
import 'package:ai_app/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:ai_app/features/splash/presentation/bloc/splash_cubit.dart';
import 'package:ai_app/features/study/data/repositories/study_repository.dart';
import 'package:ai_app/features/study/data/stores/study_store.dart';
import 'package:ai_app/features/study/presentation/progress/bloc/progress_cubit.dart';
import 'package:ai_app/features/study/presentation/quiz/bloc/quiz_cubit.dart';
import 'package:ai_app/features/study/presentation/review/bloc/review_cubit.dart';
import 'package:ai_app/features/user/data/repositories/user_repository.dart';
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
    // Async init: the reinstall wipe must finish before anything reads it.
    ..registerSingletonAsync<SecureStorage>(() async {
      final storage = SecureStorage();
      await storage.init();
      return storage;
    })
    ..registerLazySingleton<UserRepository>(
      () => UserRepository(storage: locator<SecureStorage>()),
      dispose: (repository) => repository.dispose(),
    )
    // One database per app: several connections to the same file lock it.
    ..registerLazySingleton<AppDatabase>(
      AppDatabase.new,
      dispose: (database) => database.close(),
    )
    ..registerLazySingleton<ConversationsStore>(
      () => ConversationsStore(locator<AppDatabase>()),
    )
    ..registerLazySingleton<ConversationRepository>(() {
      return ConversationRepository(
        genkit: genkit,
        store: locator<ConversationsStore>(),
        model: geminiModel == null || geminiModel.isEmpty
            ? ConversationRepository.defaultModel
            : geminiModel,
      );
    })
    ..registerLazySingleton<StudyStore>(
      () => StudyStore(locator<AppDatabase>()),
    )
    ..registerLazySingleton<StudyRepository>(
      () => StudyRepository(store: locator<StudyStore>()),
    )
    ..registerFactory<QuizCubit>(() {
      return QuizCubit(
        conversationRepository: locator<ConversationRepository>(),
        studyRepository: locator<StudyRepository>(),
      );
    })
    ..registerFactory<ReviewCubit>(() {
      return ReviewCubit(studyRepository: locator<StudyRepository>());
    })
    ..registerFactory<ProgressCubit>(() {
      return ProgressCubit(studyRepository: locator<StudyRepository>());
    })
    ..registerFactory<SplashCubit>(() {
      return SplashCubit(userRepository: locator<UserRepository>());
    })
    ..registerFactory<OnboardingCubit>(() {
      return OnboardingCubit(userRepository: locator<UserRepository>());
    })
    ..registerFactory<ProfileCubit>(() {
      return ProfileCubit(userRepository: locator<UserRepository>());
    })
    ..registerFactory<EditUsernameCubit>(() {
      return EditUsernameCubit(userRepository: locator<UserRepository>());
    })
    ..registerFactory<EditInterestsCubit>(() {
      return EditInterestsCubit(userRepository: locator<UserRepository>());
    })
    ..registerFactory<AccountCubit>(() {
      return AccountCubit(
        userRepository: locator<UserRepository>(),
        conversationRepository: locator<ConversationRepository>(),
        studyRepository: locator<StudyRepository>(),
      );
    })
    ..registerFactory<ConversationThreadCubit>(() {
      return ConversationThreadCubit(
        conversationRepository: locator<ConversationRepository>(),
      );
    })
    ..registerFactory<LearnCubit>(() {
      return LearnCubit(
        userRepository: locator<UserRepository>(),
        conversationRepository: locator<ConversationRepository>(),
      );
    })
    ..registerFactory<HistoryCubit>(() {
      return HistoryCubit(
        userRepository: locator<UserRepository>(),
        conversationRepository: locator<ConversationRepository>(),
      );
    })
    ..registerFactory<HomeCubit>(() {
      return HomeCubit(
        userRepository: locator<UserRepository>(),
        conversationRepository: locator<ConversationRepository>(),
      );
    });

  await locator.allReady();
}
