import 'package:dio/dio.dart' as dio;
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/core/network/http_client_exception.dart';
import 'package:portfolio_web/core/network/response.dart';

class MockDio extends Mock implements dio.Dio {}

void main() {
  late MockDio mockDio;
  late HttpClient httpClient;

  setUp(() {
    mockDio = MockDio();
    httpClient = HttpClient(mockDio);
  });

  group('HttpClient', () {
    test('get returns Response when dio succeeds', () async {
      final dioResponse = dio.Response<Map<String, dynamic>>(
        requestOptions: dio.RequestOptions(path: '/about'),
        statusCode: 200,
        data: {'name': 'Thiago'},
      );
      when(
        () => mockDio.get<Map<String, dynamic>>(
          '/about',
          queryParameters: {'lang': 'pt'},
        ),
      ).thenAnswer((_) async => dioResponse);

      final result = await httpClient.get<Map<String, dynamic>>(
        '/about',
        queryParameters: {'lang': 'pt'},
      );

      expect(result, isA<Response<Map<String, dynamic>>>());
      expect(result.statusCode, 200);
      expect(result.data, {'name': 'Thiago'});
      verify(
        () => mockDio.get<Map<String, dynamic>>(
          '/about',
          queryParameters: {'lang': 'pt'},
        ),
      ).called(1);
    });

    test('get throws HttpClientException with API error message when dio fails with response body', () async {
      final requestOptions = dio.RequestOptions(path: '/projects/unknown');
      final dioException = dio.DioException(
        requestOptions: requestOptions,
        response: dio.Response<Map<String, dynamic>>(
          requestOptions: requestOptions,
          statusCode: 404,
          data: {'error': 'Not found'},
        ),
        type: dio.DioExceptionType.badResponse,
      );
      when(() => mockDio.get<dynamic>('/projects/unknown'))
          .thenThrow(dioException);

      await expectLater(
        () => httpClient.get<dynamic>('/projects/unknown'),
        throwsA(
          isA<HttpClientException>()
              .having((e) => e.message, 'message', 'Not found')
              .having((e) => e.statusCode, 'statusCode', 404)
              .having((e) => e.cause, 'cause', dioException),
        ),
      );
    });

    test('get throws HttpClientException with fallback message when dio fails without response', () async {
      final requestOptions = dio.RequestOptions(path: '/about');
      final dioException = dio.DioException(
        requestOptions: requestOptions,
        message: 'Connection refused',
        type: dio.DioExceptionType.connectionError,
      );
      when(() => mockDio.get<dynamic>('/about')).thenThrow(dioException);

      await expectLater(
        () => httpClient.get<dynamic>('/about'),
        throwsA(
          isA<HttpClientException>()
              .having((e) => e.message, 'message', 'Connection refused')
              .having((e) => e.statusCode, 'statusCode', isNull)
              .having((e) => e.cause, 'cause', dioException),
        ),
      );
    });
  });
}
