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

/// In-memory placeholder until platform secure storage is integrated.
///
/// TODO(storage): replace with a Keychain/Keystore backed implementation.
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
