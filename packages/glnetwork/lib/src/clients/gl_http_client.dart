import '../request/api_request.dart';
import '../response/api_response.dart';

/// Contract for HTTP access.
abstract class GlHttpClient {
  /// Sends [request] and parses the JSON body with [parser].
  Future<ApiResponse<T>> send<T>(
    ApiRequest request, {
    required T Function(Map<String, dynamic> json) parser,
  });
}
