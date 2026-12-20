import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/education/data/datasources/education_remote_datasource.dart';
import 'package:portfolio_web/features/education/data/models/education_model.dart';
import 'package:portfolio_web/features/education/data/repositories/education_repository_impl.dart';
import 'package:portfolio_web/features/education/domain/entities/education.dart';

class MockEducationRemoteDatasource extends Mock
    implements EducationRemoteDatasource {}

void main() {
  late MockEducationRemoteDatasource mockDatasource;
  late EducationRepositoryImpl repository;

  setUp(() {
    mockDatasource = MockEducationRemoteDatasource();
    repository = EducationRepositoryImpl(mockDatasource);
  });

  group('EducationRepositoryImpl', () {
    test('maps models to entities and sorts by startDate descending', () async {
      when(() => mockDatasource.getEducations()).thenAnswer(
        (_) async => const [
          EducationModel(
            uuid: '1',
            course: 'Tecnico',
            description: 'Ensino tecnico',
            educationalInstitution: 'ETEC',
            startDate: '2018-02-01',
            endDate: '2019-12-01',
          ),
          EducationModel(
            uuid: '2',
            course: 'Bacharelado',
            description: 'Graduacao',
            educationalInstitution: 'USP',
            startDate: '2020-02-01',
            endDate: null,
          ),
        ],
      );

      final result = await repository.getEducations();

      expect(result, const [
        Education(
          uuid: '2',
          course: 'Bacharelado',
          description: 'Graduacao',
          educationalInstitution: 'USP',
          startDate: '2020-02-01',
          endDate: null,
        ),
        Education(
          uuid: '1',
          course: 'Tecnico',
          description: 'Ensino tecnico',
          educationalInstitution: 'ETEC',
          startDate: '2018-02-01',
          endDate: '2019-12-01',
        ),
      ]);
    });
  });
}
