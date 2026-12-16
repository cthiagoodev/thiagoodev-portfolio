import 'package:portfolio_web/features/skills/data/datasources/skills_remote_datasource.dart';
import 'package:portfolio_web/features/skills/domain/entities/skill.dart';
import 'package:portfolio_web/features/skills/domain/repositories/skills_repository.dart';

class SkillsRepositoryImpl implements SkillsRepository {
  static const List<String> _skillPriority = [
    'flutter',
    'dart',
    'go',
    'kotlin',
    'postgresql',
    'docker',
    'kubernetes',
    'linux',
    'aws',
    'gcp',
    'firebase',
    'rust',
  ];

  static final Map<String, int> _priorityByLabel = {
    for (var index = 0; index < _skillPriority.length; index++)
      _skillPriority[index]: index,
  };

  final SkillsRemoteDatasource _remoteDatasource;

  const SkillsRepositoryImpl(this._remoteDatasource);

  @override
  Future<List<Skill>> getSkills() async {
    final models = await _remoteDatasource.getSkills();
    final skills = models.map((model) => model.toEntity()).toList();
    skills.sort(_compareSkills);
    return skills;
  }

  int _compareSkills(Skill first, Skill second) {
    final firstPriority = _priorityByLabel[first.label.trim().toLowerCase()];
    final secondPriority = _priorityByLabel[second.label.trim().toLowerCase()];

    if (firstPriority != null || secondPriority != null) {
      if (firstPriority == null) {
        return 1;
      }
      if (secondPriority == null) {
        return -1;
      }
      return firstPriority.compareTo(secondPriority);
    }

    return first.label.toLowerCase().compareTo(second.label.toLowerCase());
  }
}
