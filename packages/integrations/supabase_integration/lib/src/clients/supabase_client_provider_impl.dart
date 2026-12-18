import 'package:glstorage/glstorage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../auth/secure_supabase_local_storage.dart';
import '../config/supabase_config.dart';
import 'supabase_client_provider.dart';

/// Standard implementation backed by `package:supabase_flutter`.
class SupabaseClientProviderImpl implements SupabaseClientProvider {
  /// Creates the provider; [secureStorage] persists the auth session in
  /// platform secure storage when provided.
  SupabaseClientProviderImpl({SecureStorageService? secureStorage})
      : _secureStorage = secureStorage;

  final SecureStorageService? _secureStorage;

  bool _initialized = false;

  @override
  bool get isInitialized => _initialized;

  @override
  Future<void> initialize(SupabaseConfig config) async {
    if (!config.isConfigured) {
      // Configuration is intentionally optional at bootstrap time so the
      // app can still run with placeholder data sources.
      return;
    }
    final secureStorage = _secureStorage;
    await Supabase.initialize(
      url: config.url,
      publishableKey: config.anonKey,
      authOptions: FlutterAuthClientOptions(
        localStorage: secureStorage == null
            ? null
            : SecureSupabaseLocalStorage(secureStorage: secureStorage),
      ),
    );
    _initialized = true;
  }
}
