import 'package:ai_app/features/home/presentation/views/home_page.dart';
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
      path: '/${HomePage.routeName}',
      name: HomePage.routeName,
      builder: (context, state) => const HomePage(),
    ),
  ],
);
