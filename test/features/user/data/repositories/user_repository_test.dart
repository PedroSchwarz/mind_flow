import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/storage/secure_storage.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uuid/uuid.dart';

class _MockSecureStorage extends Mock implements SecureStorage {}

class _MockUuid extends Mock implements Uuid {}

void main() {
  const user = User(
    id: 'id-1',
    username: 'John',
    interests: {UserInterest.music, UserInterest.food},
  );

  setUpAll(() => registerFallbackValue(SecureStorageKey.user));

  late _MockSecureStorage storage;
  late _MockUuid uuid;
  late UserRepository repository;

  setUp(() {
    storage = _MockSecureStorage();
    uuid = _MockUuid();
    repository = UserRepository(storage: storage, uuid: uuid);
    when(() => storage.write(any(), any())).thenAnswer((_) async {});
    when(() => storage.delete(any())).thenAnswer((_) async {});
  });

  tearDown(() => repository.dispose());

  test('User survives a JSON round trip', () {
    expect(
      User.fromJson(
        jsonDecode(jsonEncode(user.toJson())) as Map<String, dynamic>,
      ),
      user,
    );
  });

  group('load', () {
    test('returns null when nothing is stored', () async {
      when(
        () => storage.read(SecureStorageKey.user),
      ).thenAnswer((_) async => null);

      expect(await repository.load(), isNull);
      expect(repository.currentUser, isNull);
    });

    test('decodes and publishes the stored user', () async {
      when(
        () => storage.read(SecureStorageKey.user),
      ).thenAnswer((_) async => jsonEncode(user.toJson()));

      expect(await repository.load(), user);
      expect(repository.currentUser, user);
      expect(repository.user, emits(user));
    });

    test('deletes an unreadable value and returns null', () async {
      when(
        () => storage.read(SecureStorageKey.user),
      ).thenAnswer((_) async => '{not json');

      expect(await repository.load(), isNull);
      verify(() => storage.delete(SecureStorageKey.user)).called(1);
    });
  });

  group('create', () {
    test('stores the user with a new UUID and a trimmed username', () async {
      when(() => uuid.v4()).thenReturn('id-1');

      final User created = await repository.create(
        username: ' John ',
        interests: {UserInterest.music, UserInterest.food},
      );

      expect(created, user);
      expect(repository.currentUser, user);
      verify(
        () => storage.write(SecureStorageKey.user, jsonEncode(user.toJson())),
      ).called(1);
    });
  });

  group('update', () {
    test('keeps the id and stores the new username and interests', () async {
      when(() => uuid.v4()).thenReturn('id-1');
      await repository.create(username: 'John', interests: user.interests);

      final User updated = await repository.update(
        username: ' Jane ',
        interests: {UserInterest.gaming},
      );

      const expected = User(
        id: 'id-1',
        username: 'Jane',
        interests: {UserInterest.gaming},
      );
      expect(updated, expected);
      expect(repository.currentUser, expected);
      verify(
        () =>
            storage.write(SecureStorageKey.user, jsonEncode(expected.toJson())),
      ).called(1);
    });

    test('keeps the fields that are left out', () async {
      when(() => uuid.v4()).thenReturn('id-1');
      await repository.create(username: 'John', interests: user.interests);

      expect(
        await repository.update(username: 'Jane'),
        user.copyWith(username: 'Jane'),
      );
      expect(
        await repository.update(interests: {UserInterest.gaming}),
        user.copyWith(username: 'Jane', interests: {UserInterest.gaming}),
      );
    });

    test('throws when there is no user', () async {
      await expectLater(
        repository.update(username: 'Jane', interests: user.interests),
        throwsStateError,
      );
      verifyNever(() => storage.write(any(), any()));
    });
  });

  test('clear deletes the stored user', () async {
    await repository.clear();

    verify(() => storage.delete(SecureStorageKey.user)).called(1);
    expect(repository.currentUser, isNull);
  });
}
