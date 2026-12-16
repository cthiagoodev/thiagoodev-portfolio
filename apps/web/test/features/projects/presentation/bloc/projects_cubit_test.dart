import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/domain/usecases/get_projects_use_case.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_cubit.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_state.dart';

class MockGetProjectsUseCase extends Mock implements GetProjectsUseCase {}

void main() {
  late MockGetProjectsUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetProjectsUseCase();
  });

  group('ProjectsCubit', () {
    const projects = [
      Project(uuid: '1', name: 'Portfolio', startDate: '2026-01-15'),
    ];

    test('initial state is ProjectsInitial', () {
      final cubit = ProjectsCubit(mockUseCase);

      expect(cubit.state, const ProjectsInitial());
    });

    blocTest<ProjectsCubit, ProjectsState>(
      'emits [ProjectsLoading, ProjectsLoaded] when load succeeds',
      build: () {
        when(() => mockUseCase()).thenAnswer((_) async => projects);
        return ProjectsCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [const ProjectsLoading(), const ProjectsLoaded(projects)],
    );

    blocTest<ProjectsCubit, ProjectsState>(
      'emits [ProjectsLoading, ProjectsError] when load throws',
      build: () {
        when(() => mockUseCase()).thenThrow(Exception('API failure'));
        return ProjectsCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const ProjectsLoading(),
        isA<ProjectsError>().having(
          (state) => state.message,
          'message',
          contains('API failure'),
        ),
      ],
    );
  });
}
