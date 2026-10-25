import 'dart:async';
import 'dart:convert';
import 'dart:io' show Directory, File, gzip;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/backup/data/exceptions/backup_exception.dart';
import 'package:mindflow/features/backup/data/models/backup_info.dart';
import 'package:mindflow/features/backup/data/repositories/backup_repository.dart';
import 'package:mindflow/features/backup/data/stores/backup_store.dart';
import 'package:mindflow/features/backup/domain/enums/backup_step.dart';
import 'package:mindflow/features/reminders/data/models/reminder_settings.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mindflow/features/study/data/repositories/daily_goal_repository.dart';
import 'package:mindflow/features/study/domain/enums/daily_goal.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';

import '../fake_preferences.dart';

// Firebase marks its classes sealed or value types so apps don't implement
// them; mocks are the only way to have them in tests.
// ignore_for_file: avoid_implementing_value_types, subtype_of_sealed_class

class _MockStorage extends Mock implements FirebaseStorage {}

class _MockReference extends Mock implements Reference {}

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockUserRepository extends Mock implements UserRepository {}

class _MockDailyGoalRepository extends Mock implements DailyGoalRepository {}

class _MockReminderRepository extends Mock implements ReminderRepository {}

class _MockFirestore extends Mock implements FirebaseFirestore {}

class _MockCollection extends Mock
    implements CollectionReference<Map<String, Object?>> {}

class _MockDocument extends Mock
    implements DocumentReference<Map<String, Object?>> {}

class _MockDocumentSnapshot extends Mock
    implements DocumentSnapshot<Map<String, Object?>> {}

class _MockSnapshot extends Mock implements TaskSnapshot {}

TaskSnapshot _snapshot({int done = 0, int total = 0, FullMetadata? metadata}) {
  final snapshot = _MockSnapshot();
  when(() => snapshot.bytesTransferred).thenReturn(done);
  when(() => snapshot.totalBytes).thenReturn(total);
  when(() => snapshot.metadata).thenReturn(metadata);
  return snapshot;
}

/// A transfer reporting halfway, then done: [UploadTask] and
/// [DownloadTask] are [Future]s of their result.
class _FakeTask extends Fake implements UploadTask, DownloadTask {
  _FakeTask(FutureOr<TaskSnapshot> Function() run)
    // After a timer: the progress events go first, as they do for real.
    : _result = Future.delayed(Duration.zero, run);

  final Future<TaskSnapshot> _result;

  @override
  Stream<TaskSnapshot> get snapshotEvents => Stream.fromIterable([
    _snapshot(done: 50, total: 100),
    _snapshot(done: 100, total: 100),
  ]);

  @override
  Future<R> then<R>(
    FutureOr<R> Function(TaskSnapshot) onValue, {
    Function? onError,
  }) => _result.then(onValue, onError: onError);
}

Matcher fails(BackupFailure failure) => throwsA(
  isA<BackupException>().having((e) => e.failure, 'failure', failure),
);

void main() {
  // Local, like the time Firebase reports.
  final updatedAt = DateTime(2026, 10, 24, 9, 30);

  late AppDatabase db;
  late _MockStorage storage;
  late _MockReference file;
  late _MockAuthRepository auth;
  late _MockUserRepository users;
  late _MockDailyGoalRepository goals;
  late _MockReminderRepository reminders;
  late _MockFirestore firestore;
  late Directory temporary;
  late FakePreferences preferences;
  late _MockDocument document;

  /// What the account document holds: what the last backup wrote.
  Map<String, Object?>? profile;
  late BackupRepository repository;

  const john = User(
    id: 'local-1',
    username: 'John',
    interests: {UserInterest.music, UserInterest('topic-1')},
  );

  BackupRepository build(AppDatabase db) => BackupRepository(
    storage: storage,
    firestore: firestore,
    authRepository: auth,
    userRepository: users,
    dailyGoalRepository: goals,
    reminderRepository: reminders,
    store: BackupStore(db),
    temporaryDirectory: () async => temporary,
    preferences: preferences,
  );

  /// What the last upload stored.
  Uint8List? uploaded;

  Uint8List encode(Map<String, Object?> json) =>
      Uint8List.fromList(gzip.encode(utf8.encode(jsonEncode(json))));

  Future<void> addConversation(AppDatabase db, String id) => db
      .into(db.conversationEntries)
      .insert(
        ConversationEntriesCompanion.insert(
          id: id,
          question: 'Q?',
          answer: 'A.',
          createdAt: updatedAt,
        ),
      );

  Future<List<String>> conversationIds(AppDatabase db) async => [
    for (final row in await db.select(db.conversationEntries).get()) row.id,
  ];

  setUpAll(() {
    registerFallbackValue(Uint8List(0));
    registerFallbackValue(SettableMetadata());
    registerFallbackValue(const GetOptions());
    registerFallbackValue(DailyGoal.initial);
    registerFallbackValue(const ReminderSettings());
    registerFallbackValue(<String, Object?>{});
    registerFallbackValue(File(''));
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    temporary = Directory.systemTemp.createTempSync('backup_test');
    preferences = FakePreferences();
    storage = _MockStorage();
    file = _MockReference();
    auth = _MockAuthRepository();
    users = _MockUserRepository();
    goals = _MockDailyGoalRepository();
    reminders = _MockReminderRepository();
    when(() => goals.currentGoal).thenReturn(DailyGoal.serious);
    when(() => goals.save(any())).thenAnswer((_) async {});
    when(
      () => reminders.currentSettings,
    ).thenReturn(const ReminderSettings(isEnabled: true, hour: 8, minute: 15));
    when(() => reminders.save(any())).thenAnswer((_) async {});
    firestore = _MockFirestore();
    uploaded = null;
    profile = null;

    final collection = _MockCollection();
    document = _MockDocument();
    when(() => firestore.collection('users')).thenReturn(collection);
    when(() => collection.doc('uid-1')).thenReturn(document);
    when(() => document.set(any())).thenAnswer((invocation) async {
      profile = invocation.positionalArguments.first as Map<String, Object?>;
    });
    when(() => document.get(any())).thenAnswer((_) async {
      final snapshot = _MockDocumentSnapshot();
      when(snapshot.data).thenReturn(profile);
      return snapshot;
    });

    when(() => users.currentUser).thenReturn(john);
    when(
      () => users.update(
        username: any(named: 'username'),
        interests: any(named: 'interests'),
      ),
    ).thenAnswer((_) async => john);

    when(() => auth.currentAccount).thenReturn(const AuthAccount(id: 'uid-1'));
    when(() => storage.ref('users/uid-1/backup.json.gz')).thenReturn(file);
    when(() => file.putData(any(), any())).thenAnswer((invocation) {
      final bytes = invocation.positionalArguments.first as Uint8List;
      return _FakeTask(() {
        uploaded = bytes;
        return _snapshot(
          metadata: FullMetadata({
            'updatedTimeMillis': updatedAt.millisecondsSinceEpoch,
          }),
        );
      });
    });
    when(() => file.writeToFile(any())).thenAnswer((invocation) {
      final destination = invocation.positionalArguments.first as File;
      return _FakeTask(() {
        final bytes = uploaded;
        if (bytes == null) {
          throw FirebaseException(plugin: 'storage', code: 'object-not-found');
        }
        destination.writeAsBytesSync(bytes);
        return _snapshot();
      });
    });

    repository = build(db);
  });

  tearDown(() async {
    await db.close();
    temporary.deleteSync(recursive: true);
  });

  group('backup', () {
    test('uploads the database to the account, gzipped JSON', () async {
      await addConversation(db, 'c1');

      final BackupInfo info = await repository.backup();

      expect(info.updatedAt, updatedAt);
      final json =
          jsonDecode(utf8.decode(gzip.decode(uploaded!)))
              as Map<String, Object?>;
      expect(json['format'], BackupRepository.format);
      expect(json['schemaVersion'], db.schemaVersion);
      expect(
        (json['tables']! as Map<String, Object?>)['conversation_entries'],
        hasLength(1),
      );
    });

    test('writes the profile to the account document', () async {
      await repository.backup();

      expect(profile?['username'], 'John');
      expect(profile?['interests'], unorderedEquals(['music', 'topic-1']));
      expect(profile?['dailyGoal'], 'serious');
      expect(profile?['reminders'], {'enabled': true, 'hour': 8, 'minute': 15});
      expect(profile, contains('updatedAt'));
    });

    test('reports each step and the upload progress', () async {
      final steps = <(BackupStep, double?)>[];

      await repository.backup(onProgress: (step, p) => steps.add((step, p)));

      expect(steps, [
        (BackupStep.preparing, null),
        (BackupStep.uploading, 0.0),
        (BackupStep.uploading, 0.5),
        (BackupStep.uploading, 1.0),
      ]);
    });

    test('a failed upload is a BackupException', () async {
      when(() => file.putData(any(), any())).thenAnswer(
        (_) => _FakeTask(
          () => throw FirebaseException(
            plugin: 'storage',
            code: 'retry-limit-exceeded',
          ),
        ),
      );

      await expectLater(repository.backup(), fails(.network));
    });
  });

  group('restore', () {
    test('replaces the device data with the backup', () async {
      await addConversation(db, 'c1');
      await repository.backup();
      final other = AppDatabase(NativeDatabase.memory());
      addTearDown(other.close);
      await addConversation(other, 'only-on-this-device');

      await build(other).restore();

      expect(await conversationIds(other), ['c1']);
    });

    test('reports the download progress, then the restore', () async {
      await repository.backup();
      final steps = <(BackupStep, double?)>[];

      await repository.restore(onProgress: (step, p) => steps.add((step, p)));

      expect(steps, [
        (BackupStep.downloading, 0.0),
        (BackupStep.downloading, 0.5),
        (BackupStep.downloading, 1.0),
        (BackupStep.restoring, null),
      ]);
      // The download is read, then deleted.
      expect(temporary.listSync(), isEmpty);
    });

    test('restores the profile after the data', () async {
      await repository.backup();

      await repository.restore();

      verify(
        () => users.update(
          username: 'John',
          interests: {UserInterest.music, const UserInterest('topic-1')},
        ),
      ).called(1);
    });

    test('restores the daily goal and the reminder time', () async {
      await repository.backup();
      // Off at 7 PM here: this device has its own permission, so they stay
      // off.
      when(
        () => reminders.currentSettings,
      ).thenReturn(const ReminderSettings());

      await repository.restore();

      verify(() => goals.save(DailyGoal.serious)).called(1);
      verify(
        () => reminders.save(const ReminderSettings(hour: 8, minute: 15)),
      ).called(1);
    });

    test('settings it does not know keep the device values', () async {
      await repository.backup();
      profile = {
        ...?profile,
        'dailyGoal': 'extreme',
        'reminders': {'enabled': true, 'hour': 25, 'minute': 0},
      };

      await repository.restore();

      verifyNever(() => goals.save(any()));
      verifyNever(() => reminders.save(any()));
    });

    test('creates the profile when the device has none', () async {
      await repository.backup();
      // From onboarding: nobody set up here yet.
      when(() => users.currentUser).thenReturn(null);
      when(
        () => users.create(
          username: any(named: 'username'),
          interests: any(named: 'interests'),
        ),
      ).thenAnswer((_) async => john);

      await repository.restore();

      verify(
        () => users.create(
          username: 'John',
          interests: {UserInterest.music, const UserInterest('topic-1')},
        ),
      ).called(1);
    });

    test('a backup without a profile keeps the device profile', () async {
      when(() => users.currentUser).thenReturn(null);
      await repository.backup();

      await repository.restore();

      // Settings are backed up without a profile too.
      verify(() => goals.save(DailyGoal.serious)).called(1);
      verifyNever(
        () => users.update(
          username: any(named: 'username'),
          interests: any(named: 'interests'),
        ),
      );
    });

    test('without a backup', () async {
      // Nothing uploaded: Storage has no file.
      await expectLater(repository.restore(), fails(.noBackup));
    });

    test('from a newer schema keeps the device data', () async {
      await addConversation(db, 'c1');
      uploaded = encode({
        'format': BackupRepository.format,
        'schemaVersion': db.schemaVersion + 1,
        'tables': <String, Object?>{},
      });

      await expectLater(repository.restore(), fails(.newerVersion));
      expect(await conversationIds(db), ['c1']);
    });

    test('of a damaged file keeps the device data', () async {
      await addConversation(db, 'c1');

      for (final Uint8List bytes in [
        Uint8List.fromList(utf8.encode('not gzip')),
        encode({'tables': <String, Object?>{}}),
        encode({
          'format': BackupRepository.format,
          'schemaVersion': db.schemaVersion,
          'tables': {
            'conversation_entries': [
              {'id': 'x', 'no_such_column': 1},
            ],
          },
        }),
      ]) {
        uploaded = bytes;
        await expectLater(repository.restore(), fails(.unreadable));
      }
      expect(await conversationIds(db), ['c1']);
      verifyNever(
        () => users.update(
          username: any(named: 'username'),
          interests: any(named: 'interests'),
        ),
      );
    });
  });

  group('lastBackup', () {
    test('when it was made', () async {
      when(file.getMetadata).thenAnswer(
        (_) async => FullMetadata({
          'updatedTimeMillis': updatedAt.millisecondsSinceEpoch,
        }),
      );

      expect(await repository.lastBackup(), BackupInfo(updatedAt: updatedAt));
    });

    test('null without one', () async {
      when(file.getMetadata).thenThrow(
        FirebaseException(plugin: 'storage', code: 'object-not-found'),
      );

      expect(await repository.lastBackup(), isNull);
    });
  });

  test('is unavailable without an account or Firebase', () async {
    when(() => auth.currentAccount).thenReturn(null);
    await expectLater(repository.backup(), fails(.unavailable));
    await expectLater(repository.restore(), fails(.unavailable));

    final withoutFirebase = BackupRepository(
      storage: null,
      firestore: null,
      authRepository: auth,
      userRepository: users,
      dailyGoalRepository: goals,
      reminderRepository: reminders,
      store: BackupStore(db),
      preferences: preferences,
    );
    expect(withoutFirebase.isAvailable, isFalse);
    when(() => auth.currentAccount).thenReturn(const AuthAccount(id: 'uid-1'));
    await expectLater(withoutFirebase.lastBackup(), fails(.unavailable));
  });

  group('this device', () {
    test('is linked to the account it backs up to or restores', () async {
      expect(await repository.isLinked(), isFalse);

      await repository.backup();
      expect(await repository.isLinked(), isTrue);

      // Another account signed in: not its backup.
      when(
        () => auth.currentAccount,
      ).thenReturn(const AuthAccount(id: 'uid-2'));
      expect(await repository.isLinked(), isFalse);
    });

    test('restoring links it too', () async {
      await repository.backup();
      await repository.clear();

      await repository.restore();

      expect(await repository.isLinked(), isTrue);
    });

    test('tells about every backup made', () async {
      final Future<BackupInfo> made = repository.backups.first;

      await repository.backup();

      expect(await made, BackupInfo(updatedAt: updatedAt));
    });

    test('backs up on its own unless turned off, until cleared', () async {
      await repository.load();
      expect(repository.autoBackup.value, isTrue);

      await repository.setAutoBackup(isEnabled: false);
      expect(repository.autoBackup.value, isFalse);
      await repository.load();
      expect(repository.autoBackup.value, isFalse);

      await repository.clear();
      expect(repository.autoBackup.value, isTrue);
    });

    test('runs one backup or restore at a time', () async {
      final Future<BackupInfo> first = repository.backup();
      expect(repository.isBusy, isTrue);
      final Future<void> second = repository.restore();

      await first;
      // The restore waited for the backup: it reads what was just uploaded.
      await second;
      expect(repository.isBusy, isFalse);
    });
  });

  group('deleteBackup', () {
    setUp(() {
      when(file.delete).thenAnswer((_) async {});
      when(document.delete).thenAnswer((_) async {});
    });

    test('deletes the file and the profile, and unlinks', () async {
      await repository.backup();

      await repository.deleteBackup();

      verify(file.delete).called(1);
      verify(document.delete).called(1);
      expect(await repository.isLinked(), isFalse);
    });

    test('without a file, still deletes the profile', () async {
      when(file.delete).thenThrow(
        FirebaseException(plugin: 'storage', code: 'object-not-found'),
      );

      await repository.deleteBackup();

      verify(document.delete).called(1);
    });

    test('offline, says so and keeps the profile', () async {
      when(file.delete).thenThrow(
        FirebaseException(plugin: 'storage', code: 'retry-limit-exceeded'),
      );

      await expectLater(repository.deleteBackup(), fails(.network));
      verifyNever(document.delete);
    });
  });
}
