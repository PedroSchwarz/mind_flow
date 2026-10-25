import 'dart:async';
import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/backup/data/repositories/backup_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Backs up on its own while signed in: a little after the learner stops
/// changing things, at most every [minInterval], and when the app comes
/// back if a change is still waiting.
///
/// It only replaces a backup this device made or restored from. Signed in
/// on a new device without restoring, the account's backup stays as it is
/// until a backup by hand says otherwise.
class AutoBackup {
  AutoBackup({
    required BackupRepository backupRepository,
    required AuthRepository authRepository,
    required Stream<void> changes,
    SharedPreferencesAsync? preferences,
    DateTime Function()? clock,
    this.quietPeriod = const Duration(minutes: 1),
    this.minInterval = const Duration(minutes: 15),
  }) : _backupRepository = backupRepository,
       _authRepository = authRepository,
       _changes = changes,
       _preferences = preferences ?? SharedPreferencesAsync(),
       _clock = clock ?? DateTime.now;

  /// Set when something changed that isn't backed up yet; kept, so a change
  /// made just before the app closed still gets backed up.
  static const String pendingKey = 'backup.pending';

  /// How long after the last change to wait, so a lesson's writes go up in
  /// one backup.
  final Duration quietPeriod;

  /// The least time between two backups made on their own.
  final Duration minInterval;

  final BackupRepository _backupRepository;
  final AuthRepository _authRepository;
  final Stream<void> _changes;
  final SharedPreferencesAsync _preferences;
  final DateTime Function() _clock;

  final List<StreamSubscription<Object?>> _subscriptions = [];
  AppLifecycleListener? _lifecycle;
  Timer? _timer;
  DateTime? _lastRun;

  /// Counts changes, so one made during a backup keeps it pending.
  int _changeCount = 0;

  void start() {
    if (_subscriptions.isNotEmpty) return;
    _subscriptions
      ..add(_changes.listen((_) => unawaited(_changed())))
      // Turned on, or signed in: a waiting change can go now.
      ..add(_backupRepository.autoBackup.listen((_) => _schedule()))
      ..add(_authRepository.account.listen((_) => _schedule()));
    _lifecycle = AppLifecycleListener(onResume: _schedule);
  }

  Future<void> dispose() async {
    _timer?.cancel();
    _lifecycle?.dispose();
    for (final StreamSubscription<Object?> subscription in _subscriptions) {
      await subscription.cancel();
    }
  }

  Future<void> _changed() async {
    // A backup's own restore writes everything again: nothing new.
    if (_backupRepository.isBusy) return;
    _changeCount++;
    await _preferences.setBool(pendingKey, true);
    _schedule(quietPeriod);
  }

  void _schedule([Duration delay = Duration.zero]) {
    _timer?.cancel();
    _timer = Timer(delay, () => unawaited(run()));
  }

  /// Backs up if a change is waiting and nothing says to hold off.
  @visibleForTesting
  Future<void> run() async {
    if (!_backupRepository.autoBackup.value ||
        !_backupRepository.isAvailable ||
        _authRepository.currentAccount == null) {
      return;
    }
    if (!(await _preferences.getBool(pendingKey) ?? false)) return;
    final DateTime now = _clock();
    if (_lastRun case final DateTime last?
        when now.difference(last) < minInterval) {
      _schedule(minInterval - now.difference(last));
      return;
    }
    if (_backupRepository.isBusy) {
      _schedule(quietPeriod);
      return;
    }
    _lastRun = now;
    final int changesBefore = _changeCount;
    try {
      // Another device's backup, or one from before this device: keep it.
      if (!await _backupRepository.isLinked() &&
          await _backupRepository.lastBackup() != null) {
        return;
      }
      await _backupRepository.backup();
      if (_changeCount == changesBefore) {
        await _preferences.setBool(pendingKey, false);
      }
    } on Object catch (e, st) {
      // Offline, most likely: the change stays pending for the next try.
      log(
        "Couldn't back up automatically",
        error: e,
        stackTrace: st,
        name: 'AutoBackup',
      );
    }
  }
}
