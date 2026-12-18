import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_integration/supabase_integration.dart';

void main() {
  test('empty environment is not configured', () {
    const config = SupabaseConfig(url: '', anonKey: '');
    expect(config.isConfigured, isFalse);
  });

  test('populated values are configured', () {
    const config = SupabaseConfig(
      url: 'https://example.supabase.co',
      anonKey: 'anon',
    );
    expect(config.isConfigured, isTrue);
  });

  test('fromEnvironment defaults to empty values', () {
    final config = SupabaseConfig.fromEnvironment();
    expect(config.url, isEmpty);
    expect(config.anonKey, isEmpty);
  });
}
