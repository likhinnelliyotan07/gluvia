/// Compile-time environment variables (`--dart-define`).
abstract final class EnvVariables {
  /// Deployment environment name.
  static const String environment =
      String.fromEnvironment('GLUVIA_ENV', defaultValue: 'dev');

  /// Supabase project URL.
  static const String supabaseUrl =
      String.fromEnvironment('GLUVIA_SUPABASE_URL');

  /// Supabase anonymous public key.
  static const String supabaseAnonKey =
      String.fromEnvironment('GLUVIA_SUPABASE_ANON_KEY');
}
