import 'dart:convert';

import 'package:http/http.dart' as http;

import '../exceptions/network_exception.dart';
import '../interceptors/interceptor.dart';
import '../request/api_request.dart';
import '../response/api_response.dart';
import 'gl_http_client.dart';

/// HTTP client implementation based on `package:http`.
///
/// TODO(network): run [interceptors] around responses and errors, map
/// status codes to typed exceptions and attach the Supabase session token.
class GlHttpClientImpl implements GlHttpClient {
  /// Creates a client with optional [interceptors].
  GlHttpClientImpl({http.Client? client, this.interceptors = const []})
      : _client = client ?? http.Client();

  final http.Client _client;

  /// Interceptors registered for this client.
  final List<Interceptor> interceptors;

  @override
  Future<ApiResponse<T>> send<T>(
    ApiRequest request, {
    required T Function(Map<String, dynamic> json) parser,
  }) async {
    var outgoing = request;
    for (final interceptor in interceptors) {
      outgoing = await interceptor.onRequest(outgoing);
    }

    final httpRequest = http.Request(outgoing.method.name, outgoing.uri)
      ..headers.addAll(outgoing.headers);
    final body = outgoing.body;
    if (body != null) {
      httpRequest.body = jsonEncode(body);
    }

    final streamed = await _client.send(httpRequest);
    final responseBody = await streamed.stream.bytesToString();

    if (streamed.statusCode < 200 || streamed.statusCode >= 300) {
      for (final interceptor in interceptors) {
        await interceptor.onError(
          NetworkException(
            'Request failed with status code ${streamed.statusCode}',
            statusCode: streamed.statusCode,
          ),
        );
      }
      throw NetworkException(
        'Request failed with status code ${streamed.statusCode}',
        statusCode: streamed.statusCode,
      );
    }

    final decoded = jsonDecode(responseBody);
    if (decoded is! Map<String, dynamic>) {
      throw const NetworkException('Unexpected response payload');
    }
    final parsed = parser(decoded);
    final response =
        ApiResponse<T>(data: parsed, statusCode: streamed.statusCode);
    for (final interceptor in interceptors) {
      await interceptor.onResponse(response);
    }
    return response;
  }
}
