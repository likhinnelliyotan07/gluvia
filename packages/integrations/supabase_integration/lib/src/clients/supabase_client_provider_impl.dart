import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_config.dart';
import 'supabase_client_provider.dart';

/// Standard implementation backed by `package:supabase_flutter`.
class SupabaseClientProviderImpl implements SupabaseClientProvider {
  /// Creates the provider.
  SupabaseClientProviderImpl();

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
    await Supabase.initialize(
      url: config.url,
      publishableKey: config.anonKey,
    );
    _initialized = true;
  }
}
