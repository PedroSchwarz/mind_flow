import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/storage/secure_storage.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}

class _MockPreferences extends Mock implements SharedPreferencesAsync {}

void main() {
  late _MockFlutterSecureStorage storage;
  late _MockPreferences preferences;
  late SecureStorage secureStorage;

  setUp(() {
    storage = _MockFlutterSecureStorage();
    preferences = _MockPreferences();
    secureStorage = SecureStorage(storage: storage, preferences: preferences);
    when(() => storage.deleteAll()).thenAnswer((_) async {});
    when(() => preferences.setBool(any(), any())).thenAnswer((_) async {});
  });

  group('init', () {
    test('wipes and then writes the marker on a fresh install', () async {
      when(
        () => preferences.getBool(SecureStorage.installMarkerKey),
      ).thenAnswer((_) async => null);

      await secureStorage.init();

      verifyInOrder([
        () => storage.deleteAll(),
        () => preferences.setBool(SecureStorage.installMarkerKey, true),
      ]);
    });

    test('does not wipe when the marker exists', () async {
      when(
        () => preferences.getBool(SecureStorage.installMarkerKey),
      ).thenAnswer((_) async => true);

      await secureStorage.init();

      verifyNever(() => storage.deleteAll());
    });

    test('does not write the marker when the wipe fails', () async {
      when(
        () => preferences.getBool(SecureStorage.installMarkerKey),
      ).thenAnswer((_) async => null);
      when(
        () => storage.deleteAll(),
      ).thenThrow(PlatformException(code: 'failed'));

      await expectLater(
        secureStorage.init(),
        throwsA(isA<PlatformException>()),
      );
      verifyNever(() => preferences.setBool(any(), any()));
    });
  });

  group('read', () {
    test('returns the stored value', () async {
      when(() => storage.read(key: 'user')).thenAnswer((_) async => 'v');

      expect(await secureStorage.read(SecureStorageKey.user), 'v');
    });

    test('wipes and returns null when the value is unreadable', () async {
      when(
        () => storage.read(key: 'user'),
      ).thenThrow(PlatformException(code: 'Failed to unwrap key'));

      expect(await secureStorage.read(SecureStorageKey.user), isNull);
      verify(() => storage.deleteAll()).called(1);
    });
  });
}
