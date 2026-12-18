import 'package:glconstants/glconstants.dart';

import '../core/config/env_variables.dart';

/// Environment-driven application configuration.
///
/// Values arrive via `--dart-define`; nothing is hardcoded.
class AppConfig {
  /// Creates a configuration.
  const AppConfig({
    required this.environment,
    required this.supabaseUrl,
    required this.supabaseAnonKey,
  });

  /// Reads the compile-time environment.
  factory AppConfig.load() => AppConfig(
        environment: AppEnvironment.fromName(EnvVariables.environment),
        supabaseUrl: EnvVariables.supabaseUrl,
        supabaseAnonKey: EnvVariables.supabaseAnonKey,
      );

  /// Active environment.
  final AppEnvironment environment;

  /// Supabase project URL (empty until configured).
  final String supabaseUrl;

  /// Supabase anonymous public key (empty until configured).
  final String supabaseAnonKey;
}
