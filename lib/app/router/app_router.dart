import 'package:ai_app/features/home/presentation/views/home_page.dart';
import 'package:ai_app/features/onboarding/presentation/views/onboarding_page.dart';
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
    GoRoute(
      path: '/${HomePage.routeName}',
      name: HomePage.routeName,
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/${ProfilePage.routeName}',
      name: ProfilePage.routeName,
      builder: (context, state) => const ProfilePage(),
    ),
  ],
);
