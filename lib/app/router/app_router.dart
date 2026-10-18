import 'package:ai_app/app/router/app_shell.dart';
import 'package:ai_app/features/conversation/presentation/views/conversation_thread_page.dart';
import 'package:ai_app/features/history/presentation/views/history_page.dart';
import 'package:ai_app/features/home/presentation/views/home_page.dart';
import 'package:ai_app/features/onboarding/presentation/views/onboarding_page.dart';
import 'package:ai_app/features/profile/presentation/views/account_page.dart';
import 'package:ai_app/features/profile/presentation/views/edit_interests_page.dart';
import 'package:ai_app/features/profile/presentation/views/edit_username_page.dart';
import 'package:ai_app/features/profile/presentation/views/profile_page.dart';
import 'package:ai_app/features/splash/presentation/views/splash_page.dart';
import 'package:go_router/go_router.dart';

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
    // The tabs. Pages pushed from them (profile, threads) are top-level
    // routes, so they cover the navigation bar.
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
          path: AccountPage.routeName,
          name: AccountPage.routeName,
          builder: (context, state) => const AccountPage(),
        ),
      ],
    ),
    GoRoute(
      path: '/${ConversationThreadPage.routeName}/:id',
      name: ConversationThreadPage.routeName,
      builder: (context, state) =>
          ConversationThreadPage(conversationId: state.pathParameters['id']!),
    ),
  ],
);
