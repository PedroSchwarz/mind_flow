part of 'onboarding_cubit.dart';

enum OnboardingStep { username, interests }

enum OnboardingFormError { username, interests, saveFailed }

@freezed
abstract class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    required String username,
    required Set<UserInterest> interests,
    required OnboardingStep step,
    required bool isSaving,
    required bool isCompleted,
    OnboardingFormError? error,
  }) = _OnboardingState;

  const OnboardingState._();

  bool get isUsernameValid => username.trim().isNotEmpty;

  bool get hasInterests => interests.isNotEmpty;

  bool get canSelectAll => interests.length < UserInterest.values.length;

  /// Whether the current step has what it needs to move on.
  bool get canContinue => switch (step) {
    .username => isUsernameValid,
    .interests => hasInterests,
  };
}
