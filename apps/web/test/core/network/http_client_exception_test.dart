import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/core/network/http_client_exception.dart';
import 'package:portfolio_web/core/network/response.dart';

void main() {
  group('HttpClientException', () {
    test('toString includes statusCode when provided', () {
      const exception = HttpClientException(
        message: 'Not found',
        statusCode: 404,
      );

      final result = exception.toString();

      expect(result, 'HttpClientException(404): Not found');
    });

    test('toString omits statusCode when null', () {
      const exception = HttpClientException(message: 'Network error');

      final result = exception.toString();

      expect(result, 'HttpClientException: Network error');
    });
  });

  group('Response', () {
    test('uses empty headers map and null data/statusCode by default', () {
      const response = Response<String>();

      expect(response.data, isNull);
      expect(response.statusCode, isNull);
      expect(response.headers, isEmpty);
    });
  });
}
