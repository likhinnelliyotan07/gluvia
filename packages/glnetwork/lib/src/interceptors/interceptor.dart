import '../request/api_request.dart';
import '../response/api_response.dart';

/// Intercepts outgoing requests and incoming responses.
abstract class Interceptor {
  /// Inspects/mutates a request before it is sent.
  Future<ApiRequest> onRequest(ApiRequest request);

  /// Inspects a response after it is received.
  Future<void> onResponse(ApiResponse<dynamic> response);

  /// Inspects transport failures.
  Future<void> onError(Object error);
}
