import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/backup/data/exceptions/backup_exception.dart';
import 'package:mindflow/features/backup/data/models/backup_info.dart';
import 'package:mindflow/features/backup/data/repositories/backup_repository.dart';
import 'package:mindflow/features/backup/domain/enums/backup_step.dart';

part 'backup_cubit.freezed.dart';
part 'backup_state.dart';

/// Backs the device's data up to the signed-in account and restores it.
class BackupCubit extends Cubit<BackupState> {
  BackupCubit({
    required BackupRepository backupRepository,
    required AuthRepository authRepository,
  }) : _backupRepository = backupRepository,
       _authRepository = authRepository,
       super(const BackupState());

  final BackupRepository _backupRepository;
  final AuthRepository _authRepository;
  StreamSubscription<String?>? _accountSubscription;
  StreamSubscription<bool>? _autoBackupSubscription;
  StreamSubscription<BackupInfo>? _backupsSubscription;

  /// The account whose backup [state] describes.
  String? _uid;

  /// Follows the account: each one signed in has its own backup to look up.
  void load() {
    _accountSubscription ??= _authRepository.account
        .map((account) => account?.id)
        .distinct()
        .listen((uid) => unawaited(_check(uid)));
    _autoBackupSubscription ??= _backupRepository.autoBackup.listen(
      (isOn) => emit(state.copyWith(isAutoBackupOn: isOn)),
      onError: addError,
    );
    // Automatic ones too, so the last backup shown stays current.
    _backupsSubscription ??= _backupRepository.backups.listen(
      (info) => emit(state.copyWith(check: .done, lastBackup: info)),
      onError: addError,
    );
  }

  Future<void> setAutoBackup({required bool isOn}) async {
    try {
      await _backupRepository.setAutoBackup(isEnabled: isOn);
    } on Exception catch (e, st) {
      addError(e, st);
    }
  }

  /// Uploads everything on the device, replacing the account's backup.
  Future<void> backUp() async {
    if (!state.canBackUp) return;
    emit(state.copyWith(status: .backingUp, failure: null));
    try {
      final BackupInfo info = await _backupRepository.backup(
        onProgress: _onProgress,
      );
      if (isClosed) return;
      emit(_finished(.backedUp).copyWith(check: .done, lastBackup: info));
    } on BackupException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(_finished(.backupFailed, failure: e.failure));
    } on Object catch (e, st) {
      // Reading the database failed; the last backup stays.
      addError(e, st);
      if (isClosed) return;
      emit(_finished(.backupFailed, failure: .unknown));
    }
  }

  /// Replaces everything on the device with the account's backup.
  Future<void> restore() async {
    if (!state.canRestore) return;
    emit(state.copyWith(status: .restoring, failure: null));
    try {
      await _backupRepository.restore(onProgress: _onProgress);
      if (isClosed) return;
      emit(_finished(.restored));
    } on BackupException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(_finished(.restoreFailed, failure: e.failure));
    } on Object catch (e, st) {
      // The database refused the rows; it's unchanged.
      addError(e, st);
      if (isClosed) return;
      emit(_finished(.restoreFailed, failure: .unknown));
    }
  }

  /// In whole percents: finer steps would only rebuild the page more often.
  void _onProgress(BackupStep step, double? progress) {
    if (isClosed) return;
    emit(
      state.copyWith(
        step: step,
        progress: progress == null ? null : (progress * 100).floor() / 100,
      ),
    );
  }

  BackupState _finished(BackupStatus status, {BackupFailure? failure}) => state
      .copyWith(status: status, failure: failure, step: null, progress: null);

  Future<void> _check(String? uid) async {
    _uid = uid;
    final bool isAvailable = uid != null && _backupRepository.isAvailable;
    emit(
      state.copyWith(
        isAvailable: isAvailable,
        check: isAvailable ? .checking : .done,
        lastBackup: null,
      ),
    );
    if (!isAvailable) return;
    try {
      final BackupInfo? info = await _backupRepository.lastBackup();
      // Another account signed in meanwhile: its own check answers.
      if (isClosed || _uid != uid) return;
      emit(state.copyWith(check: .done, lastBackup: info));
    } on BackupException catch (e, st) {
      addError(e, st);
      if (isClosed || _uid != uid) return;
      emit(state.copyWith(check: .failed));
    }
  }

  @override
  Future<void> close() async {
    await _accountSubscription?.cancel();
    await _autoBackupSubscription?.cancel();
    await _backupsSubscription?.cancel();
    return super.close();
  }
}
