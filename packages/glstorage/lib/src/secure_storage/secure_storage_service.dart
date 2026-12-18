import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Contract for storing small sensitive values (e.g. session tokens).
abstract class SecureStorageService {
  /// Reads a previously stored value.
  Future<String?> read(String key);

  /// Stores a value.
  Future<void> write(String key, String value);

  /// Deletes a value.
  Future<void> delete(String key);

  /// Deletes all values.
  Future<void> clear();
}

/// In-memory placeholder used by tests and platforms without a keystore.
class InMemorySecureStorageService implements SecureStorageService {
  final Map<String, String> _values = <String, String>{};

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;

  @override
  Future<void> delete(String key) async => _values.remove(key);

  @override
  Future<void> clear() async => _values.clear();
}

/// Keychain/Keystore-backed implementation via `flutter_secure_storage`.
class FlutterSecureStorageSecureStorageService implements SecureStorageService {
  /// Creates the service, optionally wrapping an injected instance.
  FlutterSecureStorageSecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ?? FlutterSecureStorage(aOptions: _androidOptions);

  static const AndroidOptions _androidOptions = AndroidOptions(
    encryptedSharedPreferences: true,
  );

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);

  @override
  Future<void> clear() => _storage.deleteAll();
}
