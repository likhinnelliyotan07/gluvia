/// Contract for local document persistence.
abstract class LocalStorageService {
  /// Reads a stored JSON document.
  Future<String?> readDocument(String key);

  /// Writes a JSON document.
  Future<void> writeDocument(String key, String value);

  /// Deletes a document.
  Future<void> deleteDocument(String key);

  /// Deletes all documents.
  Future<void> clearAll();
}

/// In-memory placeholder until a local database is integrated.
///
/// TODO(storage): back this with Hive/Isar once the offline strategy is
/// decided.
class InMemoryLocalStorageService implements LocalStorageService {
  final Map<String, String> _documents = <String, String>{};

  @override
  Future<String?> readDocument(String key) async => _documents[key];

  @override
  Future<void> writeDocument(String key, String value) async =>
      _documents[key] = value;

  @override
  Future<void> deleteDocument(String key) async => _documents.remove(key);

  @override
  Future<void> clearAll() async => _documents.clear();
}
