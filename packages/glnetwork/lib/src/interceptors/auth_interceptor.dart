import '../request/api_request.dart';
import '../response/api_response.dart';
import 'interceptor.dart';

/// Adds the authorization header once session management is wired.
class AuthInterceptor extends Interceptor {
  /// Creates an auth interceptor.
  AuthInterceptor();

  @override
  Future<ApiRequest> onRequest(ApiRequest request) async {
    // TODO(auth): read the session token via the glauth session manager
    // and set the authorization header here.
    return request;
  }

  @override
  Future<void> onResponse(ApiResponse<dynamic> response) async {}

  @override
  Future<void> onError(Object error) async {}
}
