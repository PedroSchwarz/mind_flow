part of 'onboarding_cubit.dart';

enum OnboardingStep { username, interests }

enum OnboardingFormError { username, interests }

@freezed
abstract class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    required String username,
    required Set<UserInterest> interests,
    required OnboardingStep step,
    required OnboardingFormError? error,
  }) = _OnboardingState;

  const OnboardingState._();
}
