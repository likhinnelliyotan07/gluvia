/// Deployment environment.
enum AppEnvironment {
  /// Local development.
  dev('dev'),

  /// Pre-production.
  staging('staging'),

  /// Production.
  prod('prod');

  const AppEnvironment(this.wireName);

  /// Stable name used on the wire / in configuration.
  final String wireName;

  /// Resolves a name to an environment, defaulting to [AppEnvironment.dev].
  static AppEnvironment fromName(String name) =>
      AppEnvironment.values.firstWhere(
        (environment) => environment.wireName == name,
        orElse: () => AppEnvironment.dev,
      );
}
