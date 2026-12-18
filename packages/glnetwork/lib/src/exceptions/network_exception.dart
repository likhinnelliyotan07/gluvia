import 'package:glcore/glcore.dart';

/// Network-layer exception; repositories map it to `glcore` failures.
class NetworkException extends GlError {
  /// Creates a network exception.
  const NetworkException(super.message, {this.statusCode, super.code});

  /// HTTP status code, when available.
  final int? statusCode;
}
