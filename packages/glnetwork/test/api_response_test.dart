import 'package:flutter_test/flutter_test.dart';
import 'package:glnetwork/glnetwork.dart';

void main() {
  test('ApiResponse classifies status codes', () {
    const ok = ApiResponse<String>(statusCode: 204);
    expect(ok.isSuccessful, isTrue);
    const error = ApiResponse<String>(statusCode: 502);
    expect(error.isSuccessful, isFalse);
  });

  test('ApiRequest equality includes method and uri', () {
    final left = ApiRequest(
      uri: Uri.parse('https://example.invalid/items'),
      method: HttpMethod.get,
    );
    final right = ApiRequest(
      uri: Uri.parse('https://example.invalid/items'),
      method: HttpMethod.get,
    );
    expect(left, right);
  });

  test('NetworkException carries a status code', () {
    const exception = NetworkException('boom', statusCode: 503);
    expect(exception.statusCode, 503);
    expect(exception.message, 'boom');
  });
}
