import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mindflow/app/storage/secure_storage_key.dart';
import 'package:shared_preferences/shared_preferences.dart';

export 'package:mindflow/app/storage/secure_storage_key.dart';

/// Encrypted key-value storage that is wiped on a fresh install.
///
/// iOS keeps Keychain items after the app is uninstalled, while UserDefaults
/// (shared_preferences) are deleted. A missing marker in shared_preferences
/// therefore means "first launch of this install": wipe the Keychain before
/// anything reads it, so a reinstall never brings back an old user.
class SecureStorage {
  SecureStorage({
    FlutterSecureStorage storage = const FlutterSecureStorage(
      // ThisDeviceOnly: never restored to another device from a backup.
      // first_unlock: readable when the app wakes in the background.
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device,
      ),
      mOptions: MacOsOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device,
      ),
    ),
    SharedPreferencesAsync? preferences,
  }) : _storage = storage,
       _preferences = preferences ?? SharedPreferencesAsync();

  static const String installMarkerKey = 'secure_storage.was_initialized';

  final FlutterSecureStorage _storage;
  final SharedPreferencesAsync _preferences;

  /// Must complete before the first read. Called once while configuring
  /// dependencies.
  Future<void> init() async {
    if (await _preferences.getBool(installMarkerKey) ?? false) return;
    await _storage.deleteAll();
    // Only after the wipe succeeded: if the app is killed in between, the next
    // launch wipes again.
    await _preferences.setBool(installMarkerKey, true);
  }

  Future<String?> read(SecureStorageKey key) async {
    try {
      return await _storage.read(key: key.value);
    } on PlatformException catch (e, st) {
      // Typically Android after a backup restore: the data came back, its
      // Keystore key didn't. It can never be decrypted, so start over.
      log(
        'Unreadable secure storage, wiping',
        error: e,
        stackTrace: st,
        name: 'SecureStorage',
      );
      await _storage.deleteAll();
      return null;
    }
  }

  Future<void> write(SecureStorageKey key, String value) {
    return _storage.write(key: key.value, value: value);
  }

  Future<void> delete(SecureStorageKey key) => _storage.delete(key: key.value);

  /// Wipes secure values only. The install marker stays, so this isn't treated
  /// as a reinstall.
  Future<void> deleteAll() => _storage.deleteAll();
}
