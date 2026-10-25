import 'dart:async';
import 'dart:convert';
import 'dart:io' show Directory, File, gzip;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/backup/data/exceptions/backup_exception.dart';
import 'package:mindflow/features/backup/data/models/backup_info.dart';
import 'package:mindflow/features/backup/data/stores/backup_store.dart';
import 'package:mindflow/features/backup/domain/enums/backup_step.dart';
import 'package:mindflow/features/reminders/data/models/reminder_settings.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mindflow/features/study/data/repositories/daily_goal_repository.dart';
import 'package:mindflow/features/study/domain/enums/daily_goal.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Backs the device up to the signed-in account and restores it from there.
/// A backup replaces the last one, and a restore replaces what's on the
/// device: nothing is merged.
///
/// - The database goes to Firebase Storage as one gzipped JSON file: it can
///   grow past what a Firestore document holds.
/// - The profile and settings (daily goal, reminder time) go to the
///   account's Firestore document, `users/{uid}`: a small record that can be
///   read without downloading the whole backup.
///
/// Without Firebase (the web, Windows and Linux, or a failed start) there's
/// nowhere to back up to: [isAvailable] is false.
class BackupRepository {
  BackupRepository({
    required FirebaseStorage? storage,
    required FirebaseFirestore? firestore,
    required AuthRepository authRepository,
    required UserRepository userRepository,
    required DailyGoalRepository dailyGoalRepository,
    required ReminderRepository reminderRepository,
    required BackupStore store,
    Future<Directory> Function()? temporaryDirectory,
    SharedPreferencesAsync? preferences,
  }) : _storage = storage,
       _firestore = firestore,
       _authRepository = authRepository,
       _userRepository = userRepository,
       _dailyGoalRepository = dailyGoalRepository,
       _reminderRepository = reminderRepository,
       _store = store,
       _temporaryDirectory = temporaryDirectory ?? getTemporaryDirectory,
       _preferences = preferences ?? SharedPreferencesAsync();

  /// Whether to back up on its own after changes.
  static const String autoKey = 'backup.auto';

  /// The account this device last backed up to or restored from: the only
  /// one whose backup it may replace on its own.
  static const String accountKey = 'backup.account';

  /// Bumped when the file's layout changes, not the database's.
  static const int format = 1;

  /// Far above any real backup; only stops a wrong file filling memory.
  static const int _maxBytes = 200 * 1024 * 1024;

  /// Offline, a Firestore write waits for the connection instead of
  /// failing: give up after this.
  static const Duration _timeout = Duration(seconds: 30);

  final FirebaseStorage? _storage;
  final FirebaseFirestore? _firestore;
  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  final DailyGoalRepository _dailyGoalRepository;
  final ReminderRepository _reminderRepository;
  final BackupStore _store;

  /// Where a download lands before it's read.
  final Future<Directory> Function() _temporaryDirectory;
  final SharedPreferencesAsync _preferences;
  final BehaviorSubject<bool> _autoBackup = BehaviorSubject.seeded(true);
  final StreamController<BackupInfo> _backups = StreamController.broadcast();

  /// The backup or restore running, which the next one waits for.
  Future<void>? _running;

  bool get isAvailable => _storage != null && _firestore != null;

  /// A backup or restore is running.
  bool get isBusy => _running != null;

  /// Whether to back up on its own after changes; on unless turned off.
  ValueStream<bool> get autoBackup => _autoBackup.stream;

  /// Every backup made, by hand or on its own.
  Stream<BackupInfo> get backups => _backups.stream;

  Future<void> load() async {
    _setAutoBackup(await _preferences.getBool(autoKey) ?? true);
  }

  Future<void> setAutoBackup({required bool isEnabled}) async {
    await _preferences.setBool(autoKey, isEnabled);
    _setAutoBackup(isEnabled);
  }

  /// Whether this device made the signed-in account's backup or restored
  /// from it, so replacing it keeps what that account had.
  Future<bool> isLinked() async {
    final String? uid = _authRepository.currentAccount?.id;
    return uid != null && await _preferences.getString(accountKey) == uid;
  }

  /// Forgets which account this device backs up to, and turns automatic
  /// backups back on: whoever signs in next starts fresh.
  Future<void> clear() async {
    await _preferences.clear(allowList: {autoKey, accountKey});
    _setAutoBackup(true);
  }

  /// Deletes the account's backup: the file and the profile document.
  ///
  /// Throws a [BackupException] when it fails.
  Future<void> deleteBackup() => _exclusive(() async {
    try {
      await _file().delete();
    } on FirebaseException catch (e) {
      if (e.code != 'object-not-found') {
        throw BackupException(_failure(e), cause: e);
      }
    }
    try {
      await _profile().delete().timeout(_timeout);
    } on FirebaseException catch (e) {
      throw BackupException(_failure(e), cause: e);
    } on TimeoutException catch (e) {
      throw BackupException(.network, cause: e);
    }
    await _preferences.remove(accountKey);
  });

  Future<void> dispose() async {
    await _autoBackup.close();
    await _backups.close();
  }

  /// The account's backup, or `null` when it has none.
  ///
  /// Throws a [BackupException] when it can't be checked.
  Future<BackupInfo?> lastBackup() async {
    try {
      final FullMetadata metadata = await _file().getMetadata();
      return BackupInfo(updatedAt: metadata.updated ?? DateTime.now());
    } on FirebaseException catch (e) {
      if (e.code == 'object-not-found') return null;
      throw BackupException(_failure(e), cause: e);
    }
  }

  /// Uploads everything on the device, replacing the account's backup: the
  /// database first, then the profile.
  ///
  /// Throws a [BackupException] when it fails. If the profile is what
  /// failed, the database is already backed up; backing up again catches
  /// the profile up.
  ///
  /// One at a time: a backup or restore already running finishes first.
  Future<BackupInfo> backup({BackupProgressCallback? onProgress}) =>
      _exclusive(() async {
        final BackupInfo info = await _backup(onProgress);
        await _link();
        if (!_backups.isClosed) _backups.add(info);
        return info;
      });

  Future<BackupInfo> _backup(BackupProgressCallback? onProgress) async {
    final Reference file = _file();
    final DocumentReference<Map<String, Object?>> profile = _profile();
    onProgress?.call(.preparing, null);
    final BackupTables tables = await _store.exportAll();
    final Uint8List bytes = await compute(_encode, (
      format: format,
      schemaVersion: _store.schemaVersion,
      tables: tables,
    ));
    try {
      onProgress?.call(.uploading, 0);
      final TaskSnapshot snapshot = await _transfer(
        file.putData(
          bytes,
          SettableMetadata(
            contentType: 'application/gzip',
            customMetadata: {'schemaVersion': '${_store.schemaVersion}'},
          ),
        ),
        (progress) => onProgress?.call(.uploading, progress),
      );
      final User? user = _userRepository.currentUser;
      final ReminderSettings reminders = _reminderRepository.currentSettings;
      await profile
          .set({
            if (user != null) ...{
              'username': user.username,
              'interests': [for (final interest in user.interests) interest.id],
            },
            'dailyGoal': _dailyGoalRepository.currentGoal.name,
            'reminders': {
              'enabled': reminders.isEnabled,
              'hour': reminders.hour,
              'minute': reminders.minute,
            },
            'updatedAt': FieldValue.serverTimestamp(),
          })
          .timeout(_timeout);
      return BackupInfo(
        updatedAt: snapshot.metadata?.updated ?? DateTime.now(),
      );
    } on FirebaseException catch (e) {
      throw BackupException(_failure(e), cause: e);
    } on TimeoutException catch (e) {
      throw BackupException(.network, cause: e);
    }
  }

  /// Replaces everything on the device with the account's backup.
  ///
  /// Throws a [BackupException] when it fails; the device's data then stays
  /// as it was.
  ///
  /// One at a time, like [backup].
  Future<void> restore({BackupProgressCallback? onProgress}) =>
      _exclusive(() async {
        await _restore(onProgress);
        await _link();
      });

  Future<void> _restore(BackupProgressCallback? onProgress) async {
    final Reference file = _file();
    final DocumentReference<Map<String, Object?>> profileDocument = _profile();
    // Both are read before anything is written, so a failed download
    // leaves the device as it was.
    final Uint8List bytes;
    final DocumentSnapshot<Map<String, Object?>> profile;
    try {
      onProgress?.call(.downloading, 0);
      bytes = await _download(
        file,
        (progress) => onProgress?.call(.downloading, progress),
      );
      // Not the cache: it may hold an older profile.
      profile = await profileDocument.get(
        const GetOptions(source: Source.server),
      );
    } on FirebaseException catch (e) {
      throw BackupException(
        e.code == 'object-not-found' ? .noBackup : _failure(e),
        cause: e,
      );
    }
    onProgress?.call(.restoring, null);
    final _Backup backup;
    try {
      backup = await compute(_decode, bytes);
    } on FormatException catch (e) {
      throw BackupException(.unreadable, cause: e);
    }
    // Newer columns would be dropped, or mean something this version
    // doesn't know: wait for the update.
    if (backup.format > format || backup.schemaVersion > _store.schemaVersion) {
      throw const BackupException(.newerVersion);
    }
    try {
      await _store.replaceAll(backup.tables);
    } on FormatException catch (e) {
      throw BackupException(.unreadable, cause: e);
    }
    // After the database: its interests may be topics that just came back.
    await _restoreProfile(profile.data() ?? const {});
  }

  /// Each part on its own: what's missing (a backup from before it was
  /// backed up) or unknown leaves the device's value.
  Future<void> _restoreProfile(Map<String, Object?> profile) async {
    if (profile case {
      'username': final String username,
      'interests': final List<Object?> interests,
    } when username.trim().isNotEmpty) {
      final Set<UserInterest> restored = {
        for (final Object? id in interests)
          if (id is String) UserInterest(id),
      };
      // None yet when restoring from onboarding: the backup's becomes it.
      if (_userRepository.currentUser == null) {
        await _userRepository.create(username: username, interests: restored);
      } else {
        await _userRepository.update(username: username, interests: restored);
      }
    }
    if (profile case {'dailyGoal': final String name}) {
      if (DailyGoal.values.asNameMap()[name] case final DailyGoal goal) {
        await _dailyGoalRepository.save(goal);
      }
    }
    // Only the time: notifications need this device's permission, so
    // they stay on or off as they are here.
    if (profile case {
      'reminders': {'hour': final int hour, 'minute': final int minute},
    } when hour >= 0 && hour < 24 && minute >= 0 && minute < 60) {
      await _reminderRepository.save(
        _reminderRepository.currentSettings.copyWith(
          hour: hour,
          minute: minute,
        ),
      );
    }
  }

  /// Remembers the signed-in account as the one this device backs up to.
  Future<void> _link() async {
    final String? uid = _authRepository.currentAccount?.id;
    if (uid != null) await _preferences.setString(accountKey, uid);
  }

  /// Runs [body] once nothing else here runs, then lets the next one go.
  Future<T> _exclusive<T>(Future<T> Function() body) async {
    for (
      Future<void>? running = _running;
      running != null;
      running = _running
    ) {
      await running;
    }
    final done = Completer<void>();
    _running = done.future;
    try {
      return await body();
    } finally {
      _running = null;
      done.complete();
    }
  }

  void _setAutoBackup(bool isEnabled) {
    if (_autoBackup.isClosed) return;
    _autoBackup.add(isEnabled);
  }

  /// Downloads [file] through a temporary file: unlike reading it into
  /// memory, that reports progress.
  Future<Uint8List> _download(
    Reference file,
    ValueChanged<double> onProgress,
  ) async {
    final Directory directory = await _temporaryDirectory();
    final temporary = File('${directory.path}/backup-download.json.gz');
    try {
      await _transfer(file.writeToFile(temporary), onProgress);
      if (await temporary.length() > _maxBytes) {
        throw const BackupException(.unreadable);
      }
      return await temporary.readAsBytes();
    } finally {
      if (temporary.existsSync()) await temporary.delete();
    }
  }

  /// Waits for [task], reporting how much of it is done. Its errors come
  /// from awaiting it; its events repeat them.
  static Future<TaskSnapshot> _transfer(
    Task task,
    ValueChanged<double> onProgress,
  ) async {
    final StreamSubscription<TaskSnapshot> subscription = task.snapshotEvents
        .listen((snapshot) {
          if (snapshot.totalBytes > 0) {
            onProgress(snapshot.bytesTransferred / snapshot.totalBytes);
          }
        }, onError: (Object _) {});
    try {
      return await task;
    } finally {
      await subscription.cancel();
    }
  }

  /// One file per account: only its owner can read or write it (see
  /// `storage.rules`).
  Reference _file() {
    final FirebaseStorage? storage = _storage;
    if (storage == null) throw const BackupException(.unavailable);
    return storage.ref('users/${_uid()}/backup.json.gz');
  }

  /// The account's document: only its owner can read or write it (see
  /// `firestore.rules`).
  DocumentReference<Map<String, Object?>> _profile() {
    final FirebaseFirestore? firestore = _firestore;
    if (firestore == null) throw const BackupException(.unavailable);
    return firestore.collection('users').doc(_uid());
  }

  String _uid() {
    final String? uid = _authRepository.currentAccount?.id;
    if (uid == null) throw const BackupException(.unavailable);
    return uid;
  }

  /// Storage's codes, then Firestore's.
  static BackupFailure _failure(FirebaseException e) => switch (e.code) {
    'retry-limit-exceeded' || 'unavailable' => .network,
    'unauthenticated' || 'unauthorized' || 'permission-denied' => .unavailable,
    _ => .unknown,
  };
}

typedef _Backup = ({int format, int schemaVersion, BackupTables tables});

/// On an isolate: a large history takes a while to encode and compress.
Uint8List _encode(_Backup backup) {
  final String json = jsonEncode({
    'format': backup.format,
    'schemaVersion': backup.schemaVersion,
    'tables': backup.tables,
  });
  return Uint8List.fromList(gzip.encode(utf8.encode(json)));
}

/// On an isolate, like [_encode]. Throws a [FormatException] for anything
/// that isn't a backup.
_Backup _decode(Uint8List bytes) {
  final Object? json;
  try {
    json = jsonDecode(utf8.decode(gzip.decode(bytes)));
  } on Exception catch (e) {
    throw FormatException('Not a backup: $e');
  }
  if (json case {
    'format': final int format,
    'schemaVersion': final int schemaVersion,
    'tables': final Map<String, Object?> tables,
  }) {
    return (
      format: format,
      schemaVersion: schemaVersion,
      tables: {
        for (final MapEntry(:key, :value) in tables.entries)
          key: switch (value) {
            final List<Object?> rows => [
              for (final row in rows)
                switch (row) {
                  final Map<String, Object?> row => row,
                  _ => throw FormatException('Not a row in $key'),
                },
            ],
            _ => throw FormatException('Not a table: $key'),
          },
      },
    );
  }
  throw const FormatException('Not a backup');
}
