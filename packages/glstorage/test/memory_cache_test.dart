import 'package:flutter_test/flutter_test.dart';
import 'package:glstorage/src/cache/cache_service.dart';

void main() {
  test('stores and retrieves values', () async {
    final cache = MemoryCacheService();
    await cache.put('key', 'value');
    expect(await cache.get<String>('key'), 'value');
  });

  test('evicts expired entries', () async {
    final cache = MemoryCacheService();
    await cache.put('key', 'value', ttl: const Duration(seconds: -1));
    expect(await cache.get<String>('key'), isNull);
  });

  test('clearAll removes everything', () async {
    final cache = MemoryCacheService();
    await cache.put('a', 1);
    await cache.put('b', 2);
    await cache.clearAll();
    expect(await cache.get<int>('a'), isNull);
    expect(await cache.get<int>('b'), isNull);
  });
}
