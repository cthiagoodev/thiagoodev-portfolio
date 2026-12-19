import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/domain/repositories/projects_repository.dart';
import 'package:portfolio_web/features/projects/domain/usecases/get_projects_use_case.dart';

class MockProjectsRepository extends Mock implements ProjectsRepository {}

void main() {
  late MockProjectsRepository mockRepository;
  late GetProjectsUseCase useCase;

  setUp(() {
    mockRepository = MockProjectsRepository();
    useCase = GetProjectsUseCase(mockRepository);
  });

  group('GetProjectsUseCase', () {
    test('call delegates to repository and returns projects', () async {
      const projects = [
        Project(uuid: '1', name: 'Portfolio', startDate: '2026-01-15'),
      ];
      when(() => mockRepository.getProjects())
          .thenAnswer((_) async => projects);

      final result = await useCase();

      expect(result, projects);
      verify(() => mockRepository.getProjects()).called(1);
    });
  });
}
