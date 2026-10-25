part of 'account_cubit.dart';

/// What the last action is doing or how it ended. Every action moves through
/// a new value, so the page reacts to each outcome once.
enum AccountStatus {
  idle,
  clearingHistory,
  historyCleared,
  clearHistoryFailed,
  loggingOut,
  loggedOut,
  logoutFailed,
  signingIn,
  signInFailed,
  deletingAccount,
  accountDeleted,
  deleteAccountFailed,
}

/// Why deleting the account failed.
enum DeleteAccountFailure {
  network,

  /// Confirmed with another account than the one signed in.
  wrongAccount,
  unknown,
}

@freezed
abstract class AccountState with _$AccountState {
  const factory AccountState({
    /// `null` until it's read from the database.
    int? conversationCount,
    @Default(AccountStatus.idle) AccountStatus status,

    /// The account signed in with; `null` when there's none.
    AuthAccount? account,

    /// What this device can sign in with; empty where accounts aren't
    /// offered.
    @Default([]) List<SignInMethod> signInMethods,

    /// The method being signed in with, for its button's spinner.
    SignInMethod? signingInWith,

    /// Why the last sign-in failed, with [AccountStatus.signInFailed].
    SignInFailure? signInFailure,

    /// Why deleting the account failed, with
    /// [AccountStatus.deleteAccountFailed].
    DeleteAccountFailure? deleteFailure,
  }) = _AccountState;

  const AccountState._();

  bool get isBusy =>
      status == .clearingHistory ||
      status == .loggingOut ||
      status == .signingIn ||
      status == .deletingAccount ||
      // Logged out or deleted: the page is on its way to onboarding.
      status == .loggedOut ||
      status == .accountDeleted;

  bool get canClearHistory => !isBusy && (conversationCount ?? 0) > 0;
}
