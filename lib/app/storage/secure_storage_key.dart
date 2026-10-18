/// Every entry kept in `SecureStorage`.
///
/// [value] is the key actually written to the Keychain/Keystore. Keep it fixed
/// once shipped: renaming the enum value is safe, changing [value] orphans
/// the stored data.
enum SecureStorageKey {
  user('user');

  const SecureStorageKey(this.value);

  final String value;
}
