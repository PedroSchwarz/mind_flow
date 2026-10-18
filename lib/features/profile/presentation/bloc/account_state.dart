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
}

@freezed
abstract class AccountState with _$AccountState {
  const factory AccountState({
    /// `null` until it's read from the database.
    int? conversationCount,
    @Default(AccountStatus.idle) AccountStatus status,
  }) = _AccountState;

  const AccountState._();

  bool get isBusy =>
      status == .clearingHistory ||
      status == .loggingOut ||
      // Logged out: the page is on its way to onboarding.
      status == .loggedOut;

  bool get canClearHistory => !isBusy && (conversationCount ?? 0) > 0;
}
