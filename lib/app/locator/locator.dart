import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/app/observability/error_reporter.dart';
import 'package:mindflow/app/speech/speech_player.dart';
import 'package:mindflow/app/speech/voice_recorder.dart';
import 'package:mindflow/app/storage/secure_storage.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/backup/data/repositories/backup_repository.dart';
import 'package:mindflow/features/backup/data/services/auto_backup.dart';
import 'package:mindflow/features/backup/data/stores/backup_store.dart';
import 'package:mindflow/features/backup/presentation/bloc/backup_cubit.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/data/stores/conversations_store.dart';
import 'package:mindflow/features/conversation/export/lesson_exporter.dart';
import 'package:mindflow/features/conversation/presentation/bloc/conversation_thread_cubit.dart';
import 'package:mindflow/features/conversation/presentation/bloc/lesson_export_cubit.dart';
import 'package:mindflow/features/conversation/presentation/explain/bloc/explain_cubit.dart';
import 'package:mindflow/features/history/presentation/bloc/history_cubit.dart';
import 'package:mindflow/features/home/presentation/bloc/home_cubit.dart';
import 'package:mindflow/features/learn/presentation/bloc/learn_cubit.dart';
import 'package:mindflow/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/paths/data/stores/paths_store.dart';
import 'package:mindflow/features/paths/presentation/bloc/path_cubit.dart';
import 'package:mindflow/features/profile/presentation/bloc/account_cubit.dart';
import 'package:mindflow/features/profile/presentation/bloc/edit_interests_cubit.dart';
import 'package:mindflow/features/profile/presentation/bloc/edit_username_cubit.dart';
import 'package:mindflow/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mindflow/features/reminders/data/review_reminder_scheduler.dart';
import 'package:mindflow/features/reminders/presentation/bloc/reminder_settings_cubit.dart';
import 'package:mindflow/features/speaking/data/repositories/pronunciation_repository.dart';
import 'package:mindflow/features/speaking/presentation/bloc/phrase_practice_cubit.dart';
import 'package:mindflow/features/splash/presentation/bloc/splash_cubit.dart';
import 'package:mindflow/features/study/data/repositories/daily_goal_repository.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/study/data/stores/study_store.dart';
import 'package:mindflow/features/study/presentation/progress/bloc/progress_cubit.dart';
import 'package:mindflow/features/study/presentation/quiz/bloc/quiz_cubit.dart';
import 'package:mindflow/features/study/presentation/review/bloc/review_cubit.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/repositories/topic_repository.dart';
import 'package:mindflow/features/topics/data/stores/topics_store.dart';
import 'package:mindflow/features/topics/presentation/bloc/topic_editor_cubit.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/firebase_options.dart';
import 'package:rxdart/rxdart.dart';

final GetIt locator = GetIt.instance;

/// [reporter] is the crash reporter main started, for code that reports a
/// caught bug.
Future<void> configureDependencies({
  ErrorReporter reporter = const ErrorReporter.disabled(),
}) async {
  final String geminiApiKey = dotenv.maybeGet('GEMINI_API_KEY')?.trim() ?? '';
  if (geminiApiKey.isEmpty) {
    throw StateError(
      'GEMINI_API_KEY is missing. Copy .env.example to .env and set it.',
    );
  }
  final String? geminiModel = dotenv.maybeGet('GEMINI_MODEL')?.trim();
  final String model = geminiModel == null || geminiModel.isEmpty
      ? ConversationRepository.defaultModel
      : geminiModel;

  final genkit = Genkit(
    plugins: [
      googleAI(apiKey: geminiApiKey),
      RetryPlugin(),
    ],
    // Prompts are not loaded from disk on mobile.
    promptDir: null,
  );

  locator
    ..registerSingleton<ErrorReporter>(reporter)
    // Async init: the reinstall wipe must finish before anything reads it.
    ..registerSingletonAsync<SecureStorage>(() async {
      final storage = SecureStorage();
      await storage.init();
      return storage;
    })
    // Accounts are optional: without Firebase the app runs without them.
    // Async: what's registered after it waits for it. Firebase was started
    // in main; without it, accounts are off.
    ..registerSingletonAsync<AuthRepository>(() async {
      if (Firebase.apps.isEmpty) return AuthRepository.unavailable();
      return AuthRepository(
        auth: FirebaseAuth.instance,
        googleSignIn: GoogleSignIn.instance,
        googleClientId: DefaultFirebaseOptions.currentPlatform?.iosClientId,
      );
    }, dispose: (repository) => repository.dispose())
    ..registerLazySingleton<UserRepository>(
      () => UserRepository(storage: locator<SecureStorage>()),
      dispose: (repository) => repository.dispose(),
    )
    // One database per app: several connections to the same file lock it.
    ..registerLazySingleton<AppDatabase>(
      AppDatabase.new,
      dispose: (database) => database.close(),
    )
    ..registerLazySingleton<TopicsStore>(
      () => TopicsStore(locator<AppDatabase>()),
    )
    // Async init: every screen names topics, so they're read before the
    // first one shows.
    ..registerSingletonAsync<TopicRepository>(
      () async {
        final repository = TopicRepository(
          store: locator<TopicsStore>(),
          userRepository: locator<UserRepository>(),
          genkit: genkit,
          model: model,
        );
        await repository.load();
        return repository;
      },
      dependsOn: [SecureStorage],
      dispose: (repository) => repository.dispose(),
    )
    ..registerFactoryParam<TopicEditorCubit, CustomTopic?, void>(
      (topic, _) => TopicEditorCubit(
        topicRepository: locator<TopicRepository>(),
        topic: topic,
      ),
    )
    ..registerLazySingleton<BackupStore>(
      () => BackupStore(locator<AppDatabase>()),
    )
    ..registerFactory<BackupCubit>(
      () => BackupCubit(
        backupRepository: locator<BackupRepository>(),
        authRepository: locator<AuthRepository>(),
      ),
    )
    ..registerLazySingleton<ConversationsStore>(
      () => ConversationsStore(locator<AppDatabase>()),
    )
    ..registerLazySingleton<ConversationRepository>(() {
      return ConversationRepository(
        genkit: genkit,
        store: locator<ConversationsStore>(),
        model: model,
        topics: () => locator<TopicRepository>().current,
      );
    })
    ..registerLazySingleton<PathsStore>(
      () => PathsStore(locator<AppDatabase>()),
    )
    ..registerLazySingleton<PathRepository>(
      () => PathRepository(
        genkit: genkit,
        store: locator<PathsStore>(),
        model: model,
        topics: () => locator<TopicRepository>().current,
      ),
    )
    ..registerFactory<PathCubit>(
      () => PathCubit(pathRepository: locator<PathRepository>()),
    )
    ..registerLazySingleton<SpeechPlayer>(
      SpeechPlayer.new,
      dispose: (player) => player.stop(),
    )
    ..registerLazySingleton<PronunciationRepository>(
      () => PronunciationRepository(genkit: genkit, model: model),
    )
    // Each practice sheet records with its own recorder, released on close.
    ..registerFactoryParam<PhrasePracticeCubit, PhrasePracticeRequest, void>(
      (request, _) => PhrasePracticeCubit(
        request: request,
        speechPlayer: locator<SpeechPlayer>(),
        recorder: VoiceRecorder(),
        pronunciationRepository: locator<PronunciationRepository>(),
      ),
    )
    ..registerLazySingleton<StudyStore>(
      () => StudyStore(locator<AppDatabase>()),
    )
    ..registerLazySingleton<StudyRepository>(
      () => StudyRepository(store: locator<StudyStore>()),
    )
    // Async init: the time zone and launch details are read once, before
    // anything schedules or asks how the app was opened.
    ..registerSingletonAsync<ReviewNotifications>(() async {
      final notifications = ReviewNotifications();
      await notifications.init();
      return notifications;
    }, dispose: (notifications) => notifications.dispose())
    ..registerSingletonAsync<ReminderRepository>(() async {
      final repository = ReminderRepository();
      await repository.load();
      return repository;
    }, dispose: (repository) => repository.dispose())
    ..registerLazySingleton<ReviewReminderScheduler>(
      () => ReviewReminderScheduler(
        reminderRepository: locator<ReminderRepository>(),
        studyRepository: locator<StudyRepository>(),
        notifications: locator<ReviewNotifications>(),
      ),
      dispose: (scheduler) => scheduler.dispose(),
    )
    ..registerFactory<ReminderSettingsCubit>(() {
      return ReminderSettingsCubit(
        reminderRepository: locator<ReminderRepository>(),
        notifications: locator<ReviewNotifications>(),
      );
    })
    ..registerFactory<QuizCubit>(() {
      return QuizCubit(
        conversationRepository: locator<ConversationRepository>(),
        studyRepository: locator<StudyRepository>(),
        pathRepository: locator<PathRepository>(),
      );
    })
    ..registerLazySingleton<LessonExporter>(
      () => LessonExporter(topics: () => locator<TopicRepository>().current),
    )
    ..registerFactory<LessonExportCubit>(
      () => LessonExportCubit(exporter: locator<LessonExporter>()),
    )
    ..registerFactory<ExplainCubit>(() {
      return ExplainCubit(
        conversationRepository: locator<ConversationRepository>(),
        studyRepository: locator<StudyRepository>(),
      );
    })
    ..registerFactory<ReviewCubit>(() {
      return ReviewCubit(studyRepository: locator<StudyRepository>());
    })
    ..registerSingletonAsync<DailyGoalRepository>(() async {
      final repository = DailyGoalRepository();
      await repository.load();
      return repository;
    }, dispose: (repository) => repository.dispose())
    // Async init: whether to back up on its own is read before it starts.
    // After what it waits for: get_it needs those registered first.
    ..registerSingletonAsync<BackupRepository>(
      () async {
        final repository = BackupRepository(
          // Started along with accounts; without it there's nowhere to back
          // up to. Storage retries for minutes by default: offline, say so
          // sooner.
          storage: Firebase.apps.isEmpty
              ? null
              : (FirebaseStorage.instance
                  ..setMaxUploadRetryTime(const Duration(minutes: 1))
                  ..setMaxDownloadRetryTime(const Duration(minutes: 1))
                  ..setMaxOperationRetryTime(const Duration(seconds: 30))),
          firestore: Firebase.apps.isEmpty ? null : FirebaseFirestore.instance,
          authRepository: locator<AuthRepository>(),
          userRepository: locator<UserRepository>(),
          dailyGoalRepository: locator<DailyGoalRepository>(),
          reminderRepository: locator<ReminderRepository>(),
          store: locator<BackupStore>(),
        );
        await repository.load();
        return repository;
      },
      dependsOn: [
        SecureStorage,
        AuthRepository,
        DailyGoalRepository,
        ReminderRepository,
      ],
      dispose: (repository) => repository.dispose(),
    )
    ..registerLazySingleton<AutoBackup>(
      () => AutoBackup(
        backupRepository: locator<BackupRepository>(),
        authRepository: locator<AuthRepository>(),
        changes: Rx.merge<Object?>([
          locator<BackupStore>().watchChanges(),
          // Edits to a profile, not loading or clearing one.
          locator<UserRepository>().user.pairwise().where(
            (users) =>
                users.first != null &&
                users.last != null &&
                users.first != users.last,
          ),
          locator<DailyGoalRepository>().goal.distinct().skip(1),
          locator<ReminderRepository>().settings.distinct().skip(1),
        ]),
      ),
      dispose: (autoBackup) => autoBackup.dispose(),
    )
    ..registerFactory<ProgressCubit>(() {
      return ProgressCubit(
        studyRepository: locator<StudyRepository>(),
        dailyGoalRepository: locator<DailyGoalRepository>(),
      );
    })
    ..registerFactory<SplashCubit>(() {
      return SplashCubit(
        userRepository: locator<UserRepository>(),
        notifications: locator<ReviewNotifications>(),
      );
    })
    ..registerFactory<OnboardingCubit>(() {
      return OnboardingCubit(
        userRepository: locator<UserRepository>(),
        authRepository: locator<AuthRepository>(),
        backupRepository: locator<BackupRepository>(),
      );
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
        authRepository: locator<AuthRepository>(),
        conversationRepository: locator<ConversationRepository>(),
        studyRepository: locator<StudyRepository>(),
        reminderRepository: locator<ReminderRepository>(),
        pathRepository: locator<PathRepository>(),
        dailyGoalRepository: locator<DailyGoalRepository>(),
        topicRepository: locator<TopicRepository>(),
        backupRepository: locator<BackupRepository>(),
      );
    })
    ..registerFactory<ConversationThreadCubit>(() {
      return ConversationThreadCubit(
        conversationRepository: locator<ConversationRepository>(),
        pathRepository: locator<PathRepository>(),
      );
    })
    ..registerFactory<LearnCubit>(() {
      return LearnCubit(
        userRepository: locator<UserRepository>(),
        conversationRepository: locator<ConversationRepository>(),
        studyRepository: locator<StudyRepository>(),
        pathRepository: locator<PathRepository>(),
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
