import 'package:portfolio_web/features/skills/domain/entities/skill.dart';
import 'package:portfolio_web/features/skills/domain/repositories/skills_repository.dart';

class GetSkillsUseCase {
  final SkillsRepository _repository;

  const GetSkillsUseCase(this._repository);

  Future<List<Skill>> call() => _repository.getSkills();
}
