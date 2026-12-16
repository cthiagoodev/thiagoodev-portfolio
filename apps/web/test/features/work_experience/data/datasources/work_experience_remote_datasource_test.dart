import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/core/network/response.dart';
import 'package:portfolio_web/features/work_experience/data/datasources/work_experience_remote_datasource.dart';
import 'package:portfolio_web/features/work_experience/data/models/work_experience_model.dart';

class MockHttpClient extends Mock implements HttpClient {}

void main() {
  late MockHttpClient mockHttpClient;
  late WorkExperienceRemoteDatasource datasource;

  setUp(() {
    mockHttpClient = MockHttpClient();
    datasource = WorkExperienceRemoteDatasource(mockHttpClient);
  });

  group('WorkExperienceRemoteDatasource', () {
    test(
      'getWorkExperiences returns parsed models when response has list',
      () async {
        const response = Response<List<dynamic>>(
          statusCode: 200,
          data: [
            {
              'uuid': '1',
              'role': 'Engenheiro de Software',
              'description': 'Desenvolvimento backend e web',
              'company': 'Acme Tech',
              'start_date': '2024-01-01',
              'end_date': null,
            },
          ],
        );
        when(() => mockHttpClient.get<List<dynamic>>('/work-experiences'))
            .thenAnswer((_) async => response);

        final result = await datasource.getWorkExperiences();

        expect(result, const [
          WorkExperienceModel(
            uuid: '1',
            role: 'Engenheiro de Software',
            description: 'Desenvolvimento backend e web',
            company: 'Acme Tech',
            startDate: '2024-01-01',
            endDate: null,
          ),
        ]);
      },
    );

    test(
      'getWorkExperiences returns empty list when response data is null',
      () async {
        const response = Response<List<dynamic>>(statusCode: 200, data: null);
        when(() => mockHttpClient.get<List<dynamic>>('/work-experiences'))
            .thenAnswer((_) async => response);

        final result = await datasource.getWorkExperiences();

        expect(result, isEmpty);
      },
    );
  });
}
