import 'package:glconstants/glconstants.dart';
import 'package:glstorage/glstorage.dart';

import '../../app/app_config.dart';
import 'env_file.dart';
import 'env_variables.dart';

/// Resolves the bootstrap configuration with layered precedence:
/// `--dart-define` values first, then the bundled `.env` file, then values
/// cached in platform secure storage from a previous launch.
///
/// Resolved credentials are rewritten to secure storage so the app keeps
/// connecting even if the env file is later removed. Secure storage
/// failures never block bootstrap.
abstract final class AppConfigLoader {
  static const String _urlCacheKey = 'gluvia.config.supabase_url';
  static const String _anonKeyCacheKey = 'gluvia.config.supabase_anon_key';

  /// Loads and resolves the configuration.
  ///
  /// [secureStorage] caches the resolved credentials and defaults to the
  /// Keychain/Keystore-backed service.
  static Future<AppConfig> load({SecureStorageService? secureStorage}) async {
    await EnvFile.load();
    final cache = secureStorage ?? FlutterSecureStorageSecureStorageService();
    final url = await _resolve(
      dartDefine: EnvVariables.supabaseUrl,
      envKey: 'GLUVIA_SUPABASE_URL',
      cacheKey: _urlCacheKey,
      cache: cache,
    );
    final anonKey = await _resolve(
      dartDefine: EnvVariables.supabaseAnonKey,
      envKey: 'GLUVIA_SUPABASE_ANON_KEY',
      cacheKey: _anonKeyCacheKey,
      cache: cache,
    );
    return AppConfig(
      environment: AppEnvironment.fromName(EnvVariables.environment),
      supabaseUrl: url,
      supabaseAnonKey: anonKey,
    );
  }

  static Future<String> _resolve({
    required String dartDefine,
    required String envKey,
    required String cacheKey,
    required SecureStorageService cache,
  }) async {
    if (dartDefine.isNotEmpty) {
      await _writeCache(cache, cacheKey, dartDefine);
      return dartDefine;
    }
    final fromEnvFile = EnvFile.read(envKey);
    if (fromEnvFile != null) {
      await _writeCache(cache, cacheKey, fromEnvFile);
      return fromEnvFile;
    }
    try {
      return await cache.read(cacheKey) ?? '';
    } on Object {
      return '';
    }
  }

  static Future<void> _writeCache(
    SecureStorageService cache,
    String key,
    String value,
  ) async {
    try {
      await cache.write(key, value);
    } on Object {
      // Secure storage is only a cache; failures never block bootstrap.
    }
  }
}
