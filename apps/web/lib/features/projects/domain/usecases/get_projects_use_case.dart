import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/domain/repositories/projects_repository.dart';

class GetProjectsUseCase {
  final ProjectsRepository _repository;

  const GetProjectsUseCase(this._repository);

  Future<List<Project>> call() => _repository.getProjects();
}
