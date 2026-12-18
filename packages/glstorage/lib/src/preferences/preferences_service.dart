/// Contract for user preferences.
abstract class PreferencesService {
  /// Reads a boolean preference.
  Future<bool?> readBool(String key);

  /// Writes a boolean preference.
  Future<void> writeBool(String key, bool value);

  /// Reads a string preference.
  Future<String?> readString(String key);

  /// Writes a string preference.
  Future<void> writeString(String key, String value);
}

/// In-memory placeholder until shared_preferences is integrated.
///
/// TODO(storage): persist via platform preferences.
class InMemoryPreferencesService implements PreferencesService {
  final Map<String, Object> _values = <String, Object>{};

  @override
  Future<bool?> readBool(String key) async => _values[key] as bool?;

  @override
  Future<void> writeBool(String key, bool value) async => _values[key] = value;

  @override
  Future<String?> readString(String key) async => _values[key] as String?;

  @override
  Future<void> writeString(String key, String value) async =>
      _values[key] = value;
}
