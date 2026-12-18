import 'package:equatable/equatable.dart';

/// HTTP methods used by the network layer.
enum HttpMethod { get, post, put, patch, delete }

/// An outgoing API request.
class ApiRequest extends Equatable {
  /// Creates a request. The full [uri] is supplied by the caller so no
  /// base URLs are hardcoded in this package.
  const ApiRequest({
    required this.uri,
    required this.method,
    this.headers = const {},
    this.body,
  });

  /// Target URL.
  final Uri uri;

  /// HTTP method.
  final HttpMethod method;

  /// Request headers.
  final Map<String, String> headers;

  /// JSON request body.
  final Map<String, dynamic>? body;

  @override
  List<Object?> get props => [uri, method, headers, body];
}
