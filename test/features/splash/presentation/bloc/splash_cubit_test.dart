import 'package:ai_app/features/onboarding/domain/enums/user_interest.dart';
import 'package:ai_app/features/splash/presentation/bloc/splash_cubit.dart';
import 'package:ai_app/features/user/data/models/user.dart';
import 'package:ai_app/features/user/data/repositories/user_repository.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockUserRepository extends Mock implements UserRepository {}

void main() {
  late _MockUserRepository repository;

  setUp(() {
    repository = _MockUserRepository();
  });

  SplashCubit buildCubit() =>
      SplashCubit(userRepository: repository, minimumDuration: Duration.zero);

  test('initial state has no navigation', () {
    expect(buildCubit().state, const SplashState(navigation: null));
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
    setUp: () => when(() => repository.load()).thenAnswer(
      (_) async => const User(
        id: 'id-1',
        username: 'John',
        interests: {UserInterest.music},
      ),
    ),
    build: buildCubit,
    act: (cubit) => cubit.load(),
    expect: () => const [SplashState(navigation: SplashNavigation.home)],
  );
}
