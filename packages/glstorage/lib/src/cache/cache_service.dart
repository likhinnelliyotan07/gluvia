/// Contract for a lightweight TTL cache.
abstract class CacheService {
  /// Reads a cached value of type [T].
  Future<T?> get<T extends Object>(String key);

  /// Caches [value] with an optional [ttl].
  Future<void> put<T extends Object>(String key, T value, {Duration? ttl});

  /// Evicts a single key.
  Future<void> invalidate(String key);

  /// Evicts everything.
  Future<void> clearAll();
}

class _CacheEntry {
  const _CacheEntry(this.value, this.expiresAt);

  final Object value;
  final DateTime? expiresAt;

  bool get isExpired => expiresAt != null && DateTime.now().isAfter(expiresAt!);
}

/// In-memory cache placeholder.
class MemoryCacheService implements CacheService {
  final Map<String, _CacheEntry> _entries = <String, _CacheEntry>{};

  @override
  Future<T?> get<T extends Object>(String key) async {
    final entry = _entries[key];
    if (entry == null) return null;
    if (entry.isExpired) {
      _entries.remove(key);
      return null;
    }
    return entry.value as T?;
  }

  @override
  Future<void> put<T extends Object>(
    String key,
    T value, {
    Duration? ttl,
  }) async {
    _entries[key] = _CacheEntry(
      value,
      ttl == null ? null : DateTime.now().add(ttl),
    );
  }

  @override
  Future<void> invalidate(String key) async => _entries.remove(key);

  @override
  Future<void> clearAll() async => _entries.clear();
}
