import 'package:equatable/equatable.dart';

/// Envelope for parsed API responses.
class ApiResponse<T> extends Equatable {
  /// Creates a response.
  const ApiResponse({required this.statusCode, this.data, this.message});

  /// HTTP status code.
  final int statusCode;

  /// Parsed payload.
  final T? data;

  /// Optional message from the server.
  final String? message;

  /// Whether the status code indicates success.
  bool get isSuccessful => statusCode >= 200 && statusCode < 300;

  @override
  List<Object?> get props => [statusCode, data, message];
}
