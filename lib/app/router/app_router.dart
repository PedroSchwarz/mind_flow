import 'package:go_router/go_router.dart';
import 'package:mindflow/app/router/app_shell.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/presentation/views/conversation_thread_page.dart';
import 'package:mindflow/features/history/presentation/views/history_page.dart';
import 'package:mindflow/features/home/presentation/views/home_page.dart';
import 'package:mindflow/features/learn/presentation/views/learn_page.dart';
import 'package:mindflow/features/onboarding/presentation/views/onboarding_page.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/paths/presentation/views/path_page.dart';
import 'package:mindflow/features/profile/presentation/views/account_page.dart';
import 'package:mindflow/features/profile/presentation/views/edit_interests_page.dart';
import 'package:mindflow/features/profile/presentation/views/edit_username_page.dart';
import 'package:mindflow/features/profile/presentation/views/profile_page.dart';
import 'package:mindflow/features/reminders/presentation/views/reminder_settings_page.dart';
import 'package:mindflow/features/splash/presentation/views/splash_page.dart';
import 'package:mindflow/features/study/presentation/progress/views/progress_page.dart';
import 'package:mindflow/features/study/presentation/quiz/views/quiz_page.dart';
import 'package:mindflow/features/study/presentation/review/views/review_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/${SplashPage.routeName}',
  routes: [
    GoRoute(
      path: '/${SplashPage.routeName}',
      name: SplashPage.routeName,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/${OnboardingPage.routeName}',
      name: OnboardingPage.routeName,
      builder: (context, state) => const OnboardingPage(),
    ),
    // The tabs. Pages pushed from them (profile, threads, lessons, quizzes)
    // are top-level routes, so they cover the navigation bar.
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/${HomePage.routeName}',
              name: HomePage.routeName,
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/${LearnPage.routeName}',
              name: LearnPage.routeName,
              builder: (context, state) => const LearnPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/${ReviewPage.routeName}',
              name: ReviewPage.routeName,
              builder: (context, state) => const ReviewPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/${HistoryPage.routeName}',
              name: HistoryPage.routeName,
              builder: (context, state) => const HistoryPage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/${ProfilePage.routeName}',
      name: ProfilePage.routeName,
      builder: (context, state) => const ProfilePage(),
      // Relative: they live under /profile, e.g. /profile/username.
      routes: [
        GoRoute(
          path: EditUsernamePage.routeName,
          name: EditUsernamePage.routeName,
          builder: (context, state) => const EditUsernamePage(),
        ),
        GoRoute(
          path: EditInterestsPage.routeName,
          name: EditInterestsPage.routeName,
          builder: (context, state) => const EditInterestsPage(),
        ),
        GoRoute(
          path: ProgressPage.routeName,
          name: ProgressPage.routeName,
          builder: (context, state) => const ProgressPage(),
        ),
        GoRoute(
          path: ReminderSettingsPage.routeName,
          name: ReminderSettingsPage.routeName,
          builder: (context, state) => const ReminderSettingsPage(),
        ),
        GoRoute(
          path: AccountPage.routeName,
          name: AccountPage.routeName,
          builder: (context, state) => const AccountPage(),
        ),
      ],
    ),
    GoRoute(
      path: '/${ConversationThreadPage.routeName}/:id',
      name: ConversationThreadPage.routeName,
      builder: (context, state) => ConversationThreadPage(
        conversationId: state.pathParameters['id']!,
        ask: state.uri.queryParameters[ConversationThreadPage.askParameter],
      ),
    ),
    GoRoute(
      path: '/${QuizPage.routeName}/:id',
      name: QuizPage.routeName,
      builder: (context, state) =>
          QuizPage(conversationId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/${PathPage.routeName}/:id',
      name: PathPage.routeName,
      builder: (context, state) =>
          PathPage(pathId: state.pathParameters['id']!),
    ),
    // Like a new lesson: the request comes as `extra` and is lost when the
    // route is restored.
    GoRoute(
      path: '/${PathPage.createRouteName}',
      name: PathPage.createRouteName,
      builder: (context, state) =>
          PathPage.create(request: state.extra as PathRequest?),
    ),
    // The lesson comes as `extra`, so it's lost when the route is restored:
    // the page then shows that there's nothing to open.
    GoRoute(
      path: '/${ConversationThreadPage.lessonRouteName}',
      name: ConversationThreadPage.lessonRouteName,
      builder: (context, state) =>
          ConversationThreadPage.lesson(lesson: state.extra as LessonRequest?),
    ),
  ],
);
