/// Where a backup or restore is, to show while it runs.
enum BackupStep {
  /// Reading the database out and compressing it.
  preparing,

  /// Sending the backup, with how much of it has gone.
  uploading,

  /// Fetching the backup, with how much of it has arrived.
  downloading,

  /// Writing the backup over the device's data.
  restoring,
}

/// Called as a backup or restore moves on: [progress] is from 0 to 1 while
/// a transfer knows its size, `null` otherwise.
typedef BackupProgressCallback =
    void Function(BackupStep step, double? progress);
