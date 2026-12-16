import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/skills/domain/entities/skill.dart';
import 'package:portfolio_web/features/skills/domain/repositories/skills_repository.dart';
import 'package:portfolio_web/features/skills/domain/usecases/get_skills_use_case.dart';

class MockSkillsRepository extends Mock implements SkillsRepository {}

void main() {
  late MockSkillsRepository mockRepository;
  late GetSkillsUseCase useCase;

  setUp(() {
    mockRepository = MockSkillsRepository();
    useCase = GetSkillsUseCase(mockRepository);
  });

  group('GetSkillsUseCase', () {
    test('call delegates to repository and returns skills', () async {
      const skills = [Skill(uuid: '1', label: 'Flutter')];
      when(() => mockRepository.getSkills()).thenAnswer((_) async => skills);

      final result = await useCase();

      expect(result, skills);
      verify(() => mockRepository.getSkills()).called(1);
    });
  });
}
