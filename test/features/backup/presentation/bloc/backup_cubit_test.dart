import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/backup/data/exceptions/backup_exception.dart';
import 'package:mindflow/features/backup/data/models/backup_info.dart';
import 'package:mindflow/features/backup/data/repositories/backup_repository.dart';
import 'package:mindflow/features/backup/domain/enums/backup_step.dart';
import 'package:mindflow/features/backup/presentation/bloc/backup_cubit.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockBackupRepository extends Mock implements BackupRepository {}

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  const john = AuthAccount(id: 'uid-1');
  final backup = BackupInfo(updatedAt: DateTime(2026, 10, 24, 9, 30));
  final newer = BackupInfo(updatedAt: DateTime(2026, 10, 24, 10));

  late _MockBackupRepository backups;
  late _MockAuthRepository auth;
  late BehaviorSubject<AuthAccount?> account;
  late BehaviorSubject<bool> autoBackup;
  late StreamController<BackupInfo> made;

  BackupCubit build() =>
      BackupCubit(backupRepository: backups, authRepository: auth);

  setUp(() {
    backups = _MockBackupRepository();
    auth = _MockAuthRepository();
    account = BehaviorSubject.seeded(john);
    autoBackup = BehaviorSubject.seeded(true);
    made = StreamController.broadcast();
    when(() => auth.account).thenAnswer((_) => account.stream);
    when(() => backups.isAvailable).thenReturn(true);
    when(() => backups.autoBackup).thenAnswer((_) => autoBackup.stream);
    when(() => backups.backups).thenAnswer((_) => made.stream);
    when(backups.lastBackup).thenAnswer((_) async => backup);
  });

  tearDown(() async {
    await account.close();
    await autoBackup.close();
    await made.close();
  });

  const signedIn = BackupState(isAvailable: true);
  final BackupState checked = signedIn.copyWith(
    check: .done,
    lastBackup: backup,
  );

  group('load', () {
    blocTest<BackupCubit, BackupState>(
      'looks up the account backup',
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [signedIn, checked],
    );

    blocTest<BackupCubit, BackupState>(
      'is unavailable when signed out',
      setUp: () => account.add(null),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [const BackupState(check: .done)],
      verify: (_) => verifyNever(backups.lastBackup),
    );

    blocTest<BackupCubit, BackupState>(
      'is unavailable without Firebase',
      setUp: () => when(() => backups.isAvailable).thenReturn(false),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [const BackupState(check: .done)],
    );

    blocTest<BackupCubit, BackupState>(
      'a failed check still allows a restore',
      setUp: () =>
          when(backups.lastBackup).thenThrow(const BackupException(.network)),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [signedIn, signedIn.copyWith(check: .failed)],
      verify: (cubit) => expect(cubit.state.canRestore, isTrue),
    );

    blocTest<BackupCubit, BackupState>(
      'checks again when signed out and back in',
      build: build,
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        account
          ..add(null)
          ..add(john);
      },
      expect: () => [
        signedIn,
        checked,
        const BackupState(check: .done),
        signedIn,
        checked,
      ],
    );
  });

  group('backUp', () {
    blocTest<BackupCubit, BackupState>(
      'updates the last backup',
      setUp: () => when(
        () => backups.backup(onProgress: any(named: 'onProgress')),
      ).thenAnswer((_) async => newer),
      build: build,
      seed: () => checked,
      act: (cubit) => cubit.backUp(),
      expect: () => [
        checked.copyWith(status: .backingUp),
        checked.copyWith(status: .backedUp, lastBackup: newer),
      ],
    );

    blocTest<BackupCubit, BackupState>(
      'reports why it failed',
      setUp: () => when(
        () => backups.backup(onProgress: any(named: 'onProgress')),
      ).thenThrow(const BackupException(.network)),
      build: build,
      seed: () => checked,
      act: (cubit) => cubit.backUp(),
      expect: () => [
        checked.copyWith(status: .backingUp),
        checked.copyWith(status: .backupFailed, failure: .network),
      ],
      errors: () => [isA<BackupException>()],
    );

    blocTest<BackupCubit, BackupState>(
      'shows each step and the percent uploaded',
      setUp: () =>
          when(
            () => backups.backup(onProgress: any(named: 'onProgress')),
          ).thenAnswer((invocation) async {
            final onProgress =
                invocation.namedArguments[#onProgress]!
                    as BackupProgressCallback;
            onProgress(.preparing, null);
            onProgress(.uploading, 0.427);
            return newer;
          }),
      build: build,
      seed: () => checked,
      act: (cubit) => cubit.backUp(),
      expect: () => [
        checked.copyWith(status: .backingUp),
        checked.copyWith(status: .backingUp, step: .preparing),
        // In whole percents.
        checked.copyWith(status: .backingUp, step: .uploading, progress: 0.42),
        checked.copyWith(status: .backedUp, lastBackup: newer),
      ],
    );

    blocTest<BackupCubit, BackupState>(
      'does nothing when unavailable',
      build: build,
      act: (cubit) => cubit.backUp(),
      expect: () => <BackupState>[],
      verify: (_) => verifyNever(
        () => backups.backup(onProgress: any(named: 'onProgress')),
      ),
    );
  });

  group('restore', () {
    blocTest<BackupCubit, BackupState>(
      'restores the backup',
      setUp: () => when(
        () => backups.restore(onProgress: any(named: 'onProgress')),
      ).thenAnswer((_) async {}),
      build: build,
      seed: () => checked,
      act: (cubit) => cubit.restore(),
      expect: () => [
        checked.copyWith(status: .restoring),
        checked.copyWith(status: .restored),
      ],
    );

    blocTest<BackupCubit, BackupState>(
      'reports why it failed',
      setUp: () => when(
        () => backups.restore(onProgress: any(named: 'onProgress')),
      ).thenThrow(const BackupException(.newerVersion)),
      build: build,
      seed: () => checked,
      act: (cubit) => cubit.restore(),
      expect: () => [
        checked.copyWith(status: .restoring),
        checked.copyWith(status: .restoreFailed, failure: .newerVersion),
      ],
      errors: () => [isA<BackupException>()],
    );

    blocTest<BackupCubit, BackupState>(
      'does nothing without a backup',
      build: build,
      seed: () => signedIn.copyWith(check: .done),
      act: (cubit) => cubit.restore(),
      expect: () => <BackupState>[],
      verify: (_) => verifyNever(
        () => backups.restore(onProgress: any(named: 'onProgress')),
      ),
    );
  });
}
