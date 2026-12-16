import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/core/network/response.dart';
import 'package:portfolio_web/features/about/data/datasources/about_remote_datasource.dart';
import 'package:portfolio_web/features/about/data/models/about_model.dart';

class MockHttpClient extends Mock implements HttpClient {}

void main() {
  late MockHttpClient mockHttpClient;
  late AboutRemoteDatasource datasource;

  setUp(() {
    mockHttpClient = MockHttpClient();
    datasource = AboutRemoteDatasource(mockHttpClient);
  });

  group('AboutRemoteDatasource', () {
    test('getAbout returns AboutModel when response has valid data', () async {
      const response = Response<Map<String, dynamic>>(
        statusCode: 200,
        data: {
          'uuid': '11111111-1111-1111-1111-111111111111',
          'name': 'Thiago Sousa',
          'phone': '+55 11 99999-9999',
          'description': 'Engenheiro de Software',
          'text': 'Resumo profissional',
        },
      );
      when(() => mockHttpClient.get<Map<String, dynamic>>('/about'))
          .thenAnswer((_) async => response);

      final result = await datasource.getAbout();

      expect(
        result,
        const AboutModel(
          uuid: '11111111-1111-1111-1111-111111111111',
          name: 'Thiago Sousa',
          phone: '+55 11 99999-9999',
          description: 'Engenheiro de Software',
          text: 'Resumo profissional',
        ),
      );
    });

    test('getAbout returns null when response data is null', () async {
      const response = Response<Map<String, dynamic>>(
        statusCode: 200,
        data: null,
      );
      when(() => mockHttpClient.get<Map<String, dynamic>>('/about'))
          .thenAnswer((_) async => response);

      final result = await datasource.getAbout();

      expect(result, isNull);
    });

    test('getAbout returns null when name is blank', () async {
      const response = Response<Map<String, dynamic>>(
        statusCode: 200,
        data: {'uuid': '11111111-1111-1111-1111-111111111111', 'name': '   '},
      );
      when(() => mockHttpClient.get<Map<String, dynamic>>('/about'))
          .thenAnswer((_) async => response);

      final result = await datasource.getAbout();

      expect(result, isNull);
    });
  });
}
