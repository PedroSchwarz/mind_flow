import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';

class _MockUserRepository extends Mock implements UserRepository {}

void main() {
  const initial = OnboardingState(
    username: '',
    interests: {},
    step: OnboardingStep.username,
    isSaving: false,
    isCompleted: false,
  );

  late _MockUserRepository repository;

  setUp(() {
    repository = _MockUserRepository();
  });

  OnboardingCubit buildCubit() => OnboardingCubit(userRepository: repository);

  test('initial state is the empty username step', () {
    expect(buildCubit().state, initial);
  });

  group('updateUsername', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'stores the raw text and clears the error',
      build: buildCubit,
      seed: () => initial.copyWith(error: OnboardingFormError.username),
      act: (cubit) => cubit.updateUsername('John '),
      expect: () => [initial.copyWith(username: 'John ')],
    );
  });

  group('toggleInterest', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'adds and then removes an interest',
      build: buildCubit,
      act: (cubit) => cubit
        ..toggleInterest(UserInterest.music)
        ..toggleInterest(UserInterest.music),
      expect: () => [
        initial.copyWith(interests: {UserInterest.music}),
        initial,
      ],
    );
  });

  group('selectAllInterests', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'selects every interest',
      build: buildCubit,
      act: (cubit) => cubit.selectAllInterests(UserInterest.builtIns),
      expect: () => [
        initial.copyWith(interests: UserInterest.builtIns.toSet()),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'does nothing when everything is already selected',
      build: buildCubit,
      seed: () => initial.copyWith(interests: UserInterest.builtIns.toSet()),
      act: (cubit) => cubit.selectAllInterests(UserInterest.builtIns),
      expect: () => const <OnboardingState>[],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'keeps what was picked and adds the rest',
      build: buildCubit,
      seed: () => initial.copyWith(interests: {const UserInterest('chess')}),
      act: (cubit) => cubit.selectAllInterests(UserInterest.builtIns),
      expect: () => [
        initial.copyWith(
          interests: {const UserInterest('chess'), ...UserInterest.builtIns},
        ),
      ],
    );
  });

  blocTest<OnboardingCubit, OnboardingState>(
    'forgets a deleted topic',
    build: buildCubit,
    seed: () => initial.copyWith(
      interests: {UserInterest.food, const UserInterest('chess')},
    ),
    act: (cubit) => cubit.forgetInterest(const UserInterest('chess')),
    expect: () => [
      initial.copyWith(interests: {UserInterest.food}),
    ],
  );

  group('handleNext', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'flags a blank username',
      build: buildCubit,
      seed: () => initial.copyWith(username: '   '),
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        initial.copyWith(username: '   ', error: OnboardingFormError.username),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'trims the username and moves to interests in a single emit',
      build: buildCubit,
      seed: () => initial.copyWith(username: ' John '),
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        initial.copyWith(username: 'John', step: OnboardingStep.interests),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'flags missing interests',
      build: buildCubit,
      seed: () => initial.copyWith(step: OnboardingStep.interests),
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        initial.copyWith(
          step: OnboardingStep.interests,
          error: OnboardingFormError.interests,
        ),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'saves the user and completes',
      setUp: () {
        when(
          () => repository.create(
            username: 'John',
            interests: {UserInterest.food},
          ),
        ).thenAnswer(
          (_) async => const User(
            id: 'id-1',
            username: 'John',
            interests: {UserInterest.food},
          ),
        );
      },
      build: buildCubit,
      seed: () => initial.copyWith(
        username: 'John',
        step: OnboardingStep.interests,
        interests: {UserInterest.food},
      ),
      act: (cubit) => cubit.handleNext(),
      expect: () {
        final OnboardingState ready = initial.copyWith(
          username: 'John',
          step: OnboardingStep.interests,
          interests: {UserInterest.food},
        );
        return [
          ready.copyWith(isSaving: true),
          ready.copyWith(isCompleted: true),
        ];
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'reports a failed save and stays on the step',
      setUp: () {
        when(
          () => repository.create(
            username: any(named: 'username'),
            interests: any(named: 'interests'),
          ),
        ).thenThrow(PlatformException(code: 'failed'));
      },
      build: buildCubit,
      seed: () => initial.copyWith(
        username: 'John',
        step: OnboardingStep.interests,
        interests: {UserInterest.food},
      ),
      act: (cubit) => cubit.handleNext(),
      expect: () {
        final OnboardingState ready = initial.copyWith(
          username: 'John',
          step: OnboardingStep.interests,
          interests: {UserInterest.food},
        );
        return [
          ready.copyWith(isSaving: true),
          ready.copyWith(error: OnboardingFormError.saveFailed),
        ];
      },
      errors: () => [isA<PlatformException>()],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'ignores next while saving',
      build: buildCubit,
      seed: () => initial.copyWith(
        step: OnboardingStep.interests,
        interests: {UserInterest.food},
        isSaving: true,
      ),
      act: (cubit) => cubit.handleNext(),
      expect: () => const <OnboardingState>[],
    );
  });

  group('handleBack', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'does nothing on the first step',
      build: buildCubit,
      act: (cubit) => cubit.handleBack(),
      expect: () => const <OnboardingState>[],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'returns to the username step and clears the error',
      build: buildCubit,
      seed: () => initial.copyWith(
        step: OnboardingStep.interests,
        error: OnboardingFormError.interests,
      ),
      act: (cubit) => cubit.handleBack(),
      expect: () => [initial],
    );
  });
}
