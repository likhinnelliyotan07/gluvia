/// Base class for error objects carrying a stable [code].
abstract class GlError implements Exception {
  /// Creates an error.
  const GlError(this.message, {this.code});

  /// Human-readable description (internal, not for direct UI display).
  final String message;

  /// Stable machine-readable code, when available.
  final String? code;

  @override
  String toString() => code == null ? message : '$code: $message';
}
