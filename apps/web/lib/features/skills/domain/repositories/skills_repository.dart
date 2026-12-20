import 'package:portfolio_web/features/skills/domain/entities/skill.dart';

abstract interface class SkillsRepository {
  Future<List<Skill>> getSkills();
}
