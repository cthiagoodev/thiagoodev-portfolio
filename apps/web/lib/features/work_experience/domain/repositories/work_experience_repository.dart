import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';

abstract interface class WorkExperienceRepository {
  Future<List<WorkExperienceGroup>> getWorkExperiences();
}
