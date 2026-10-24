enum BackupFailure {
  /// No account, or no Firebase on this device.
  unavailable,

  /// No connection to the backup service.
  network,

  /// The account has no backup to restore.
  noBackup,

  /// Made by a newer version of the app: update this one to restore it.
  newerVersion,

  /// The backup can't be read: damaged, or from a schema this version
  /// can't map.
  unreadable,
  unknown,
}

class BackupException implements Exception {
  const BackupException(this.failure, {this.cause});

  final BackupFailure failure;
  final Object? cause;

  @override
  String toString() => 'BackupException(${failure.name}): $cause';
}
