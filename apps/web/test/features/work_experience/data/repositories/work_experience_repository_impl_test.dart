import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/work_experience/data/datasources/work_experience_remote_datasource.dart';
import 'package:portfolio_web/features/work_experience/data/models/work_experience_model.dart';
import 'package:portfolio_web/features/work_experience/data/repositories/work_experience_repository_impl.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_role.dart';

class MockWorkExperienceRemoteDatasource extends Mock
    implements WorkExperienceRemoteDatasource {}

void main() {
  late MockWorkExperienceRemoteDatasource mockDatasource;
  late WorkExperienceRepositoryImpl repository;

  setUp(() {
    mockDatasource = MockWorkExperienceRemoteDatasource();
    repository = WorkExperienceRepositoryImpl(mockDatasource);
  });

  group('WorkExperienceRepositoryImpl', () {
    test('groups roles by company and prioritizes current companies then recent startDate', () async {
      when(() => mockDatasource.getWorkExperiences()).thenAnswer(
        (_) async => const [
          WorkExperienceModel(
            uuid: '1',
            role: 'Dev Junior',
            description: 'Inicio',
            company: 'Old Corp',
            startDate: '2020-01-01',
            endDate: '2021-12-01',
          ),
          WorkExperienceModel(
            uuid: '2',
            role: 'Dev Pleno',
            description: 'Crescimento',
            company: 'Current Inc',
            startDate: '2022-01-01',
            endDate: '2023-06-01',
          ),
          WorkExperienceModel(
            uuid: '3',
            role: 'Tech Lead',
            description: 'Lideranca',
            company: 'Current Inc',
            startDate: '2023-07-01',
            endDate: null,
          ),
        ],
      );

      final result = await repository.getWorkExperiences();

      expect(result, const [
        WorkExperienceGroup(
          company: 'Current Inc',
          roles: [
            WorkExperienceRole(
              uuid: '3',
              role: 'Tech Lead',
              description: 'Lideranca',
              startDate: '2023-07-01',
              endDate: null,
            ),
            WorkExperienceRole(
              uuid: '2',
              role: 'Dev Pleno',
              description: 'Crescimento',
              startDate: '2022-01-01',
              endDate: '2023-06-01',
            ),
          ],
        ),
        WorkExperienceGroup(
          company: 'Old Corp',
          roles: [
            WorkExperienceRole(
              uuid: '1',
              role: 'Dev Junior',
              description: 'Inicio',
              startDate: '2020-01-01',
              endDate: '2021-12-01',
            ),
          ],
        ),
      ]);
    });
  });
}
