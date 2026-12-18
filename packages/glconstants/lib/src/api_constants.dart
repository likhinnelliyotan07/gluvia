/// Non-sensitive API constants.
///
/// NOTE: base URLs, API keys and secrets are injected through the
/// environment (`--dart-define`, CI secrets) and must never be hardcoded
/// here.
abstract final class ApiConstants {
  /// Standard request timeout.
  static const Duration requestTimeout = Duration(seconds: 30);

  /// Timeout for long-running requests (uploads, exports).
  static const Duration longRequestTimeout = Duration(seconds: 120);

  /// Default page size for paginated endpoints.
  static const int defaultPageSize = 25;

  /// Authorization header name.
  static const String authorizationHeader = 'Authorization';

  /// Bearer token prefix.
  static const String bearerPrefix = 'Bearer';

  /// Content type header name.
  static const String contentTypeHeader = 'Content-Type';

  /// JSON content type.
  static const String jsonContentType = 'application/json';
}
