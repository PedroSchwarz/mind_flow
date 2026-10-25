import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/backup/data/exceptions/backup_exception.dart';
import 'package:mindflow/features/backup/data/models/backup_info.dart';
import 'package:mindflow/features/backup/data/repositories/backup_repository.dart';
import 'package:mindflow/features/backup/data/services/auto_backup.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

import '../fake_preferences.dart';

class _MockBackupRepository extends Mock implements BackupRepository {}

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const john = AuthAccount(id: 'uid-1');
  final backup = BackupInfo(updatedAt: DateTime(2026, 10, 24));

  late _MockBackupRepository backups;
  late _MockAuthRepository auth;
  late FakePreferences preferences;
  late StreamController<void> changes;
  late BehaviorSubject<bool> isOn;
  late BehaviorSubject<AuthAccount?> account;
  late bool isBusy;

  setUp(() {
    backups = _MockBackupRepository();
    auth = _MockAuthRepository();
    preferences = FakePreferences();
    changes = StreamController.broadcast();
    isOn = BehaviorSubject.seeded(true);
    account = BehaviorSubject.seeded(john);
    isBusy = false;

    when(() => backups.autoBackup).thenAnswer((_) => isOn.stream);
    when(() => backups.isAvailable).thenReturn(true);
    when(() => backups.isBusy).thenAnswer((_) => isBusy);
    when(backups.isLinked).thenAnswer((_) async => true);
    when(backups.lastBackup).thenAnswer((_) async => backup);
    when(
      () => backups.backup(onProgress: any(named: 'onProgress')),
    ).thenAnswer((_) async => backup);
    when(() => auth.account).thenAnswer((_) => account.stream);
    when(() => auth.currentAccount).thenAnswer((_) => account.value);
  });

  tearDown(() async {
    await changes.close();
    await isOn.close();
    await account.close();
  });

  /// Started, with time under the test's control.
  AutoBackup start(FakeAsync async) {
    final start = DateTime(2026, 10, 24, 9);
    final autoBackup = AutoBackup(
      backupRepository: backups,
      authRepository: auth,
      changes: changes.stream,
      preferences: preferences,
      clock: () => start.add(async.elapsed),
    )..start();
    async.flushMicrotasks();
    return autoBackup;
  }

  void verifyBackups(int count) {
    if (count == 0) {
      verifyNever(() => backups.backup(onProgress: any(named: 'onProgress')));
    } else {
      verify(
        () => backups.backup(onProgress: any(named: 'onProgress')),
      ).called(count);
    }
  }

  test('backs up a minute after the last change', () {
    fakeAsync((async) {
      final AutoBackup autoBackup = start(async);

      changes.add(null);
      async.elapse(const Duration(seconds: 30));
      // Another change restarts the wait.
      changes.add(null);
      async.elapse(const Duration(seconds: 59));
      verifyBackups(0);

      async.elapse(const Duration(seconds: 2));
      verifyBackups(1);
      expect(preferences.values[AutoBackup.pendingKey], isFalse);
      unawaited(autoBackup.dispose());
    });
  });

  test('at most every fifteen minutes', () {
    fakeAsync((async) {
      final AutoBackup autoBackup = start(async);
      changes.add(null);
      async.elapse(const Duration(minutes: 2));
      verifyBackups(1);

      changes.add(null);
      async.elapse(const Duration(minutes: 5));
      verifyBackups(0);

      async.elapse(const Duration(minutes: 10));
      verifyBackups(1);
      unawaited(autoBackup.dispose());
    });
  });

  test('a change from before the app closed goes up at start', () {
    fakeAsync((async) {
      preferences.values[AutoBackup.pendingKey] = true;

      final AutoBackup autoBackup = start(async);
      async.elapse(Duration.zero);

      verifyBackups(1);
      unawaited(autoBackup.dispose());
    });
  });

  test('nothing without an account, or when turned off', () {
    fakeAsync((async) {
      account.add(null);
      final AutoBackup autoBackup = start(async);
      changes.add(null);
      async.elapse(const Duration(minutes: 2));
      verifyBackups(0);

      // Signing in sends what's waiting, unless turned off.
      isOn.add(false);
      account.add(john);
      async.elapse(const Duration(minutes: 2));
      verifyBackups(0);

      isOn.add(true);
      async.elapse(Duration.zero);
      verifyBackups(1);
      unawaited(autoBackup.dispose());
    });
  });

  test("keeps another device's backup", () {
    fakeAsync((async) {
      when(backups.isLinked).thenAnswer((_) async => false);
      final AutoBackup autoBackup = start(async);

      changes.add(null);
      async.elapse(const Duration(minutes: 2));

      verifyBackups(0);
      unawaited(autoBackup.dispose());
    });
  });

  test('an account without a backup gets its first one', () {
    fakeAsync((async) {
      when(backups.isLinked).thenAnswer((_) async => false);
      when(backups.lastBackup).thenAnswer((_) async => null);
      final AutoBackup autoBackup = start(async);

      changes.add(null);
      async.elapse(const Duration(minutes: 2));

      verifyBackups(1);
      unawaited(autoBackup.dispose());
    });
  });

  test("a restore's own writes are not changes", () {
    fakeAsync((async) {
      final AutoBackup autoBackup = start(async);
      isBusy = true;

      changes.add(null);
      async.elapse(const Duration(minutes: 2));

      verifyBackups(0);
      expect(preferences.values[AutoBackup.pendingKey], isNull);
      unawaited(autoBackup.dispose());
    });
  });

  test('a failed backup keeps the change pending', () {
    fakeAsync((async) {
      when(
        () => backups.backup(onProgress: any(named: 'onProgress')),
      ).thenThrow(const BackupException(BackupFailure.network));
      final AutoBackup autoBackup = start(async);

      changes.add(null);
      async.elapse(const Duration(minutes: 2));

      expect(preferences.values[AutoBackup.pendingKey], isTrue);
      unawaited(autoBackup.dispose());
    });
  });
}
