import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_role.dart';
import 'package:portfolio_web/features/work_experience/domain/usecases/get_work_experiences_use_case.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_cubit.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_state.dart';

class MockGetWorkExperiencesUseCase extends Mock
    implements GetWorkExperiencesUseCase {}

void main() {
  late MockGetWorkExperiencesUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetWorkExperiencesUseCase();
  });

  group('WorkExperienceCubit', () {
    const groups = [
      WorkExperienceGroup(
        company: 'Acme Tech',
        roles: [
          WorkExperienceRole(
            uuid: '1',
            role: 'Engenheiro',
            description: 'Backend',
            startDate: '2024-01-01',
          ),
        ],
      ),
    ];

    test('initial state is WorkExperienceInitial', () {
      final cubit = WorkExperienceCubit(mockUseCase);

      expect(cubit.state, const WorkExperienceInitial());
    });

    blocTest<WorkExperienceCubit, WorkExperienceState>(
      'emits [WorkExperienceLoading, WorkExperienceLoaded] when load succeeds',
      build: () {
        when(() => mockUseCase()).thenAnswer((_) async => groups);
        return WorkExperienceCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const WorkExperienceLoading(),
        const WorkExperienceLoaded(groups),
      ],
    );

    blocTest<WorkExperienceCubit, WorkExperienceState>(
      'emits [WorkExperienceLoading, WorkExperienceError] when load throws',
      build: () {
        when(() => mockUseCase()).thenThrow(Exception('API failure'));
        return WorkExperienceCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const WorkExperienceLoading(),
        isA<WorkExperienceError>().having(
          (state) => state.message,
          'message',
          contains('API failure'),
        ),
      ],
    );
  });
}
