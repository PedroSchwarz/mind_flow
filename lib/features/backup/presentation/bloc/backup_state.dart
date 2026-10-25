part of 'backup_cubit.dart';

/// What the last action is doing or how it ended. Every action moves through
/// a new value, so the page reacts to each outcome once.
enum BackupStatus {
  idle,
  backingUp,
  backedUp,
  backupFailed,
  restoring,
  restored,
  restoreFailed,
}

/// Where looking up the account's last backup is.
enum BackupCheck { checking, done, failed }

@freezed
abstract class BackupState with _$BackupState {
  const factory BackupState({
    /// Whether there's an account to back up to.
    @Default(false) bool isAvailable,

    /// Whether it backs up on its own after changes.
    @Default(true) bool isAutoBackupOn,
    @Default(BackupCheck.checking) BackupCheck check,

    /// The account's backup; `null` when it has none, or until [check] is
    /// done.
    BackupInfo? lastBackup,
    @Default(BackupStatus.idle) BackupStatus status,

    /// Why the last backup or restore failed.
    BackupFailure? failure,

    /// Where the running backup or restore is; `null` when none runs.
    BackupStep? step,

    /// How much of [step] is done, from 0 to 1; `null` when that isn't
    /// known.
    double? progress,
  }) = _BackupState;

  const BackupState._();

  bool get isBusy => status == .backingUp || status == .restoring;

  bool get canBackUp => isAvailable && !isBusy;

  /// Also when the check failed: the restore says itself if there's nothing.
  bool get canRestore => canBackUp && (lastBackup != null || check == .failed);
}
