import '../config/supabase_config.dart';

/// Contract for the Supabase client lifecycle.
abstract class SupabaseClientProvider {
  /// Whether the client is initialized.
  bool get isInitialized;

  /// Initializes the client with [config].
  Future<void> initialize(SupabaseConfig config);
}
