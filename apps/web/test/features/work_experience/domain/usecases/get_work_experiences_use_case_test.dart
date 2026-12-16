import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_role.dart';
import 'package:portfolio_web/features/work_experience/domain/repositories/work_experience_repository.dart';
import 'package:portfolio_web/features/work_experience/domain/usecases/get_work_experiences_use_case.dart';

class MockWorkExperienceRepository extends Mock
    implements WorkExperienceRepository {}

void main() {
  late MockWorkExperienceRepository mockRepository;
  late GetWorkExperiencesUseCase useCase;

  setUp(() {
    mockRepository = MockWorkExperienceRepository();
    useCase = GetWorkExperiencesUseCase(mockRepository);
  });

  group('GetWorkExperiencesUseCase', () {
    test(
      'call delegates to repository and returns grouped experiences',
      () async {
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
        when(() => mockRepository.getWorkExperiences())
            .thenAnswer((_) async => groups);

        final result = await useCase();

        expect(result, groups);
        verify(() => mockRepository.getWorkExperiences()).called(1);
      },
    );
  });
}
