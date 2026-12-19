import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/projects/data/datasources/projects_remote_datasource.dart';
import 'package:portfolio_web/features/projects/data/models/project_model.dart';
import 'package:portfolio_web/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';

class MockProjectsRemoteDatasource extends Mock
    implements ProjectsRemoteDatasource {}

void main() {
  late MockProjectsRemoteDatasource mockDatasource;
  late ProjectsRepositoryImpl repository;

  setUp(() {
    mockDatasource = MockProjectsRemoteDatasource();
    repository = ProjectsRepositoryImpl(mockDatasource);
  });

  group('ProjectsRepositoryImpl', () {
    test('maps models preserving url and repoUrl, slices dates, and sorts by startDate descending', () async {
      when(() => mockDatasource.getProjects()).thenAnswer(
        (_) async => const [
          ProjectModel(
            uuid: '1',
            name: 'Old Project',
            url: '   ',
            repoUrl: 'https://github.com/thiagoodev/old',
            createdAt: '2024-03-10T00:00:00Z',
            pushedAt: '2024-06-20T00:00:00Z',
          ),
          ProjectModel(
            uuid: '2',
            name: 'New Project',
            url: 'https://new.dev',
            repoUrl: 'https://github.com/thiagoodev/new',
            skills: [ProjectSkillModel(label: 'Flutter')],
            createdAt: '2026-01-15T00:00:00Z',
          ),
        ],
      );

      final result = await repository.getProjects();

      expect(result, const [
        Project(
          uuid: '2',
          name: 'New Project',
          url: 'https://new.dev',
          repoUrl: 'https://github.com/thiagoodev/new',
          startDate: '2026-01-15',
          endDate: null,
          skills: ['Flutter'],
        ),
        Project(
          uuid: '1',
          name: 'Old Project',
          url: null,
          repoUrl: 'https://github.com/thiagoodev/old',
          startDate: '2024-03-10',
          endDate: '2024-06-20',
          skills: [],
        ),
      ]);
    });
  });
}
