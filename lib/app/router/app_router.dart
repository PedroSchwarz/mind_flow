import 'package:ai_app/features/home/presentations/views/home_page.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/${HomePage.routeName}',
  routes: [
    GoRoute(
      path: '/${HomePage.routeName}',
      name: HomePage.routeName,
      builder: (context, state) => const HomePage(),
    ),
  ],
);
