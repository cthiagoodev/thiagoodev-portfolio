import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/skills/data/datasources/skills_remote_datasource.dart';
import 'package:portfolio_web/features/skills/data/models/skill_model.dart';
import 'package:portfolio_web/features/skills/data/repositories/skills_repository_impl.dart';
import 'package:portfolio_web/features/skills/domain/entities/skill.dart';

class MockSkillsRemoteDatasource extends Mock
    implements SkillsRemoteDatasource {}

void main() {
  late MockSkillsRemoteDatasource mockDatasource;
  late SkillsRepositoryImpl repository;

  setUp(() {
    mockDatasource = MockSkillsRemoteDatasource();
    repository = SkillsRepositoryImpl(mockDatasource);
  });

  group('SkillsRepositoryImpl', () {
    test(
      'sorts priority skills first then alphabetically and trims blank fields',
      () async {
        when(() => mockDatasource.getSkills()).thenAnswer(
          (_) async => const [
            SkillModel(uuid: '1', label: 'Zebra', url: '   '),
            SkillModel(uuid: '2', label: 'Angular', imagePath: '  '),
            SkillModel(uuid: '3', label: 'Dart'),
            SkillModel(
              uuid: '4',
              label: 'Flutter',
              url: ' https://flutter.dev ',
            ),
          ],
        );

        final result = await repository.getSkills();

        expect(result, const [
          Skill(uuid: '4', label: 'Flutter', url: 'https://flutter.dev'),
          Skill(uuid: '3', label: 'Dart'),
          Skill(uuid: '2', label: 'Angular', imagePath: null),
          Skill(uuid: '1', label: 'Zebra', url: null),
        ]);
      },
    );
  });
}
