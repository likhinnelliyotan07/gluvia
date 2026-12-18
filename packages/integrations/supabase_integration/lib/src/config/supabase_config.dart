/// Supabase connection configuration.
///
/// Values are injected through the environment (`--dart-define`) and are
/// never hardcoded; only the anonymous public key belongs on clients.
class SupabaseConfig {
  /// Creates a configuration.
  const SupabaseConfig({required this.url, required this.anonKey});

  /// Reads configuration from `String.fromEnvironment` entries:
  /// `GLUVIA_SUPABASE_URL` and `GLUVIA_SUPABASE_ANON_KEY`.
  factory SupabaseConfig.fromEnvironment() => SupabaseConfig(
        url: const String.fromEnvironment('GLUVIA_SUPABASE_URL'),
        anonKey: const String.fromEnvironment('GLUVIA_SUPABASE_ANON_KEY'),
      );

  /// Project URL (`https://<project>.supabase.co`).
  final String url;

  /// Anonymous public key (never service keys on clients).
  final String anonKey;

  /// Whether the configuration is usable.
  bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;
}
