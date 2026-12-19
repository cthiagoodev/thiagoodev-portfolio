import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/core/network/response.dart';
import 'package:portfolio_web/features/projects/data/datasources/projects_remote_datasource.dart';
import 'package:portfolio_web/features/projects/data/models/project_model.dart';

class MockHttpClient extends Mock implements HttpClient {}

void main() {
  late MockHttpClient mockHttpClient;
  late ProjectsRemoteDatasource datasource;

  setUp(() {
    mockHttpClient = MockHttpClient();
    datasource = ProjectsRemoteDatasource(mockHttpClient);
  });

  group('ProjectsRemoteDatasource', () {
    test('getProjects returns parsed models when response has list', () async {
      const response = Response<List<dynamic>>(
        statusCode: 200,
        data: [
          {
            'uuid': '1',
            'name': 'Portfolio',
            'description': 'Meu portfolio',
            'url': null,
            'repo_url': 'https://github.com/thiagoodev/portfolio',
            'skills': [
              {'label': 'Flutter'},
              {'label': 'Dart'},
            ],
            'pushed_at': '2026-12-01T10:00:00Z',
            'created_at': '2026-01-15T10:00:00Z',
          },
        ],
      );
      when(() => mockHttpClient.get<List<dynamic>>('/projects'))
          .thenAnswer((_) async => response);

      final result = await datasource.getProjects();

      expect(result, const [
        ProjectModel(
          uuid: '1',
          name: 'Portfolio',
          description: 'Meu portfolio',
          url: null,
          repoUrl: 'https://github.com/thiagoodev/portfolio',
          skills: [
            ProjectSkillModel(label: 'Flutter'),
            ProjectSkillModel(label: 'Dart'),
          ],
          pushedAt: '2026-12-01T10:00:00Z',
          createdAt: '2026-01-15T10:00:00Z',
        ),
      ]);
    });

    test('getProjects returns empty list when response data is null', () async {
      const response = Response<List<dynamic>>(statusCode: 200, data: null);
      when(() => mockHttpClient.get<List<dynamic>>('/projects'))
          .thenAnswer((_) async => response);

      final result = await datasource.getProjects();

      expect(result, isEmpty);
    });
  });
}
