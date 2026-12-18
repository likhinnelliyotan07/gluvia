import 'package:glutils/glutils.dart';

import '../request/api_request.dart';
import '../response/api_response.dart';
import 'interceptor.dart';

/// Logs the request/response lifecycle via [GlLogger].
class LoggingInterceptor extends Interceptor {
  /// Creates a logging interceptor.
  LoggingInterceptor(this._logger);

  final GlLogger _logger;

  @override
  Future<ApiRequest> onRequest(ApiRequest request) async {
    _logger.log('-> ${request.method.name} ${request.uri}');
    return request;
  }

  @override
  Future<void> onResponse(ApiResponse<dynamic> response) async {
    _logger.log(
      '<- ${response.statusCode} (${response.isSuccessful ? 'ok' : 'error'})',
    );
  }

  @override
  Future<void> onError(Object error) async {
    _logger.warning('x- $error');
  }
}
