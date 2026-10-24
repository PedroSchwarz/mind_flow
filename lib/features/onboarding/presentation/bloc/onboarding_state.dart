part of 'onboarding_cubit.dart';

/// [welcome] is only where accounts are offered: it's where an existing
/// learner signs in to bring their backup back instead of starting over.
enum OnboardingStep { welcome, username, interests, account }

enum OnboardingFormError {
  username,
  interests,
  saveFailed,
  signInFailed,
  restoreFailed,
}

@freezed
abstract class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    required String username,
    required Set<UserInterest> interests,
    required OnboardingStep step,
    required bool isSaving,
    required bool isCompleted,

    /// What this device can sign in with. Empty where accounts aren't
    /// offered: then there's no welcome or account step.
    required List<SignInMethod> signInMethods,

    /// The account signed in with; `null` until there's one.
    AuthAccount? account,

    /// The method being signed in with, for its button's spinner.
    SignInMethod? signingInWith,

    /// Why signing in failed, with [OnboardingFormError.signInFailed].
    SignInFailure? signInFailure,

    /// Bringing the account's backup back.
    @Default(false) bool isRestoring,

    /// Where the restore is, and how much of it is done; see [BackupStep].
    BackupStep? restoreStep,
    double? restoreProgress,

    /// Why restoring failed, with [OnboardingFormError.restoreFailed].
    BackupFailure? restoreFailure,

    /// Signed in, but the account had no backup: set up a profile instead.
    @Default(false) bool hasNoBackup,
    OnboardingFormError? error,
  }) = _OnboardingState;

  const OnboardingState._();

  bool get isUsernameValid => username.trim().isNotEmpty;

  bool get hasInterests => interests.isNotEmpty;

  /// Saving, signing in or restoring: nothing else can start.
  bool get isBusy => isSaving || signingInWith != null || isRestoring;

  bool get hasWelcome => signInMethods.isNotEmpty;

  /// The numbered steps, in order. The welcome isn't one of them, and the
  /// account step is left out once signed in.
  List<OnboardingStep> get steps => [
    .username,
    .interests,
    if (signInMethods.isNotEmpty && account == null) .account,
  ];

  /// Where back leaves onboarding instead of going to a step before.
  OnboardingStep get firstStep => hasWelcome ? .welcome : .username;

  /// Whether the current step has what it needs to move on.
  bool get canContinue => switch (step) {
    .welcome => true,
    .username => isUsernameValid,
    .interests => hasInterests,
    // Signing in is optional: continuing skips it.
    .account => true,
  };
}
