import 'package:flutter_test/flutter_test.dart';
import 'package:glconstants/glconstants.dart';
import 'package:glstorage/glstorage.dart';
import 'package:patientapp/src/core/config/app_config_loader.dart';
import 'package:patientapp/src/core/config/env_file.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    // Keep tests hermetic regardless of the local `.env` asset contents.
    EnvFile.loadForTest(<String, String>{});
  });

  test('resolves empty credentials without env file or secure cache', () async {
    final config = await AppConfigLoader.load(
      secureStorage: InMemorySecureStorageService(),
    );
    expect(config.environment, AppEnvironment.dev);
    expect(config.supabaseUrl, isEmpty);
    expect(config.supabaseAnonKey, isEmpty);
  });

  test('prefers env file values over the secure cache', () async {
    EnvFile.loadForTest(<String, String>{
      'GLUVIA_SUPABASE_URL': 'https://envfile.supabase.co',
      'GLUVIA_SUPABASE_ANON_KEY': 'sb_publishable_envfile',
    });
    final secureStorage = InMemorySecureStorageService();
    await secureStorage.write(
      'gluvia.config.supabase_url',
      'https://cached.supabase.co',
    );

    final config = await AppConfigLoader.load(secureStorage: secureStorage);

    expect(config.supabaseUrl, 'https://envfile.supabase.co');
    expect(config.supabaseAnonKey, 'sb_publishable_envfile');
  });

  test('falls back to credentials cached in secure storage', () async {
    final secureStorage = InMemorySecureStorageService();
    await secureStorage.write(
      'gluvia.config.supabase_url',
      'https://cached.supabase.co',
    );
    await secureStorage.write(
      'gluvia.config.supabase_anon_key',
      'sb_publishable_cached',
    );

    final config = await AppConfigLoader.load(secureStorage: secureStorage);

    expect(config.supabaseUrl, 'https://cached.supabase.co');
    expect(config.supabaseAnonKey, 'sb_publishable_cached');
  });
}
