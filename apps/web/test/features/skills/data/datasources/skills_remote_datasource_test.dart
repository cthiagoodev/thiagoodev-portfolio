import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/core/network/response.dart';
import 'package:portfolio_web/features/skills/data/datasources/skills_remote_datasource.dart';
import 'package:portfolio_web/features/skills/data/models/skill_model.dart';

class MockHttpClient extends Mock implements HttpClient {}

void main() {
  late MockHttpClient mockHttpClient;
  late SkillsRemoteDatasource datasource;

  setUp(() {
    mockHttpClient = MockHttpClient();
    datasource = SkillsRemoteDatasource(mockHttpClient);
  });

  group('SkillsRemoteDatasource', () {
    test('getSkills returns parsed models when response has list', () async {
      const response = Response<List<dynamic>>(
        statusCode: 200,
        data: [
          {
            'uuid': '1',
            'label': 'Flutter',
            'url': 'https://flutter.dev',
            'image_path': null,
          },
        ],
      );
      when(() => mockHttpClient.get<List<dynamic>>('/skills'))
          .thenAnswer((_) async => response);

      final result = await datasource.getSkills();

      expect(result, const [
        SkillModel(
          uuid: '1',
          label: 'Flutter',
          url: 'https://flutter.dev',
          imagePath: null,
        ),
      ]);
    });

    test('getSkills returns empty list when response data is null', () async {
      const response = Response<List<dynamic>>(statusCode: 200, data: null);
      when(() => mockHttpClient.get<List<dynamic>>('/skills'))
          .thenAnswer((_) async => response);

      final result = await datasource.getSkills();

      expect(result, isEmpty);
    });
  });
}
