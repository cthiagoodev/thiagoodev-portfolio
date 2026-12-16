import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';
import 'package:portfolio_web/features/work_experience/domain/repositories/work_experience_repository.dart';

class GetWorkExperiencesUseCase {
  final WorkExperienceRepository _repository;

  const GetWorkExperiencesUseCase(this._repository);

  Future<List<WorkExperienceGroup>> call() => _repository.getWorkExperiences();
}
