import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/core/network/response.dart';
import 'package:portfolio_web/features/education/data/datasources/education_remote_datasource.dart';
import 'package:portfolio_web/features/education/data/models/education_model.dart';

class MockHttpClient extends Mock implements HttpClient {}

void main() {
  late MockHttpClient mockHttpClient;
  late EducationRemoteDatasource datasource;

  setUp(() {
    mockHttpClient = MockHttpClient();
    datasource = EducationRemoteDatasource(mockHttpClient);
  });

  group('EducationRemoteDatasource', () {
    test(
      'getEducations returns parsed models when response has list',
      () async {
        const response = Response<List<dynamic>>(
          statusCode: 200,
          data: [
            {
              'uuid': '1',
              'course': 'Ciencia da Computacao',
              'description': 'Bacharelado',
              'educational_institution': 'Universidade Federal',
              'start_date': '2020-02-01',
              'end_date': '2024-12-01',
            },
          ],
        );
        when(() => mockHttpClient.get<List<dynamic>>('/educations'))
            .thenAnswer((_) async => response);

        final result = await datasource.getEducations();

        expect(result, const [
          EducationModel(
            uuid: '1',
            course: 'Ciencia da Computacao',
            description: 'Bacharelado',
            educationalInstitution: 'Universidade Federal',
            startDate: '2020-02-01',
            endDate: '2024-12-01',
          ),
        ]);
      },
    );

    test(
      'getEducations returns empty list when response data is null',
      () async {
        const response = Response<List<dynamic>>(statusCode: 200, data: null);
        when(() => mockHttpClient.get<List<dynamic>>('/educations'))
            .thenAnswer((_) async => response);

        final result = await datasource.getEducations();

        expect(result, isEmpty);
      },
    );
  });
}
