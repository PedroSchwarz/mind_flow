import 'package:freezed_annotation/freezed_annotation.dart';

part 'backup_info.freezed.dart';

/// The account's backup, as stored: what's needed to say when it was made.
@freezed
abstract class BackupInfo with _$BackupInfo {
  const factory BackupInfo({required DateTime updatedAt}) = _BackupInfo;
}
