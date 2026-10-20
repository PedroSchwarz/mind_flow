import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/splash/presentation/bloc/splash_cubit.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';

class _MockUserRepository extends Mock implements UserRepository {}

class _MockReviewNotifications extends Mock implements ReviewNotifications {}

void main() {
  const user = User(
    id: 'id-1',
    username: 'John',
    interests: {UserInterest.music},
  );

  late _MockUserRepository repository;
  late _MockReviewNotifications notifications;

  setUp(() {
    repository = _MockUserRepository();
    notifications = _MockReviewNotifications();
    when(() => notifications.takeLaunchedFromReminder()).thenReturn(false);
  });

  SplashCubit buildCubit({Duration minimumDuration = Duration.zero}) =>
      SplashCubit(
        userRepository: repository,
        notifications: notifications,
        minimumDuration: minimumDuration,
      );

  test('initial state has no navigation', () {
    expect(buildCubit().state, const SplashState());
  });

  blocTest<SplashCubit, SplashState>(
    'goes to onboarding when no user is stored',
    setUp: () => when(() => repository.load()).thenAnswer((_) async => null),
    build: buildCubit,
    act: (cubit) => cubit.load(),
    expect: () => const [SplashState(navigation: SplashNavigation.onboarding)],
  );

  blocTest<SplashCubit, SplashState>(
    'goes home when a user is stored',
    setUp: () => when(() => repository.load()).thenAnswer((_) async => user),
    build: buildCubit,
    act: (cubit) => cubit.load(),
    expect: () => const [SplashState(navigation: SplashNavigation.home)],
  );

  blocTest<SplashCubit, SplashState>(
    'goes to the review when a reminder opened the app',
    setUp: () {
      when(() => repository.load()).thenAnswer((_) async => user);
      when(() => notifications.takeLaunchedFromReminder()).thenReturn(true);
    },
    build: buildCubit,
    act: (cubit) => cubit.load(),
    expect: () => const [SplashState(navigation: SplashNavigation.review)],
  );

  blocTest<SplashCubit, SplashState>(
    'goes to onboarding when a reminder opened the app without a user',
    setUp: () {
      when(() => repository.load()).thenAnswer((_) async => null);
      when(() => notifications.takeLaunchedFromReminder()).thenReturn(true);
    },
    build: buildCubit,
    act: (cubit) => cubit.load(),
    expect: () => const [SplashState(navigation: SplashNavigation.onboarding)],
    // Taken anyway, so it can't send a later launch to the review.
    verify: (_) => verify(() => notifications.takeLaunchedFromReminder()),
  );

  blocTest<SplashCubit, SplashState>(
    'stays on the splash until the minimum duration has passed',
    setUp: () => when(() => repository.load()).thenAnswer((_) async => null),
    build: () => buildCubit(minimumDuration: const Duration(milliseconds: 200)),
    act: (cubit) => unawaited(cubit.load()),
    wait: const Duration(milliseconds: 50),
    expect: () => const <SplashState>[],
  );

  blocTest<SplashCubit, SplashState>(
    'loads the user during the minimum duration, not after it',
    setUp: () => when(() => repository.load()).thenAnswer(
      (_) => Future.delayed(const Duration(milliseconds: 100), () => null),
    ),
    build: () => buildCubit(minimumDuration: const Duration(milliseconds: 100)),
    act: (cubit) => unawaited(cubit.load()),
    // Sequential would take 200 ms.
    wait: const Duration(milliseconds: 160),
    expect: () => const [SplashState(navigation: SplashNavigation.onboarding)],
  );
}
