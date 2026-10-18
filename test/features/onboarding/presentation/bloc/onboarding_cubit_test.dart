import 'package:ai_app/features/onboarding/domain/enums/user_interest.dart';
import 'package:ai_app/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const initial = OnboardingState(
    username: '',
    interests: {},
    step: OnboardingStep.username,
    error: null,
    isCompleted: false,
  );

  test('initial state is the empty username step', () {
    expect(OnboardingCubit().state, initial);
  });

  group('updateUsername', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'stores the raw text and clears the error',
      build: OnboardingCubit.new,
      seed: () => initial.copyWith(error: OnboardingFormError.username),
      act: (cubit) => cubit.updateUsername('John '),
      expect: () => [initial.copyWith(username: 'John ')],
    );
  });

  group('toggleInterest', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'adds and then removes an interest',
      build: OnboardingCubit.new,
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
      build: OnboardingCubit.new,
      act: (cubit) => cubit.selectAllInterests(),
      expect: () => [initial.copyWith(interests: UserInterest.values.toSet())],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'does nothing when everything is already selected',
      build: OnboardingCubit.new,
      seed: () => initial.copyWith(interests: UserInterest.values.toSet()),
      act: (cubit) => cubit.selectAllInterests(),
      expect: () => const <OnboardingState>[],
    );
  });

  group('handleNext', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'flags a blank username',
      build: OnboardingCubit.new,
      seed: () => initial.copyWith(username: '   '),
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        initial.copyWith(username: '   ', error: OnboardingFormError.username),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'trims the username and moves to interests in a single emit',
      build: OnboardingCubit.new,
      seed: () => initial.copyWith(username: ' John '),
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        initial.copyWith(username: 'John', step: OnboardingStep.interests),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'flags missing interests',
      build: OnboardingCubit.new,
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
      'completes when interests are selected',
      build: OnboardingCubit.new,
      seed: () => initial.copyWith(
        step: OnboardingStep.interests,
        interests: {UserInterest.food},
      ),
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        initial.copyWith(
          step: OnboardingStep.interests,
          interests: {UserInterest.food},
          isCompleted: true,
        ),
      ],
    );
  });

  group('handleBack', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'does nothing on the first step',
      build: OnboardingCubit.new,
      act: (cubit) => cubit.handleBack(),
      expect: () => const <OnboardingState>[],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'returns to the username step and clears the error',
      build: OnboardingCubit.new,
      seed: () => initial.copyWith(
        step: OnboardingStep.interests,
        error: OnboardingFormError.interests,
      ),
      act: (cubit) => cubit.handleBack(),
      expect: () => [initial],
    );
  });
}
