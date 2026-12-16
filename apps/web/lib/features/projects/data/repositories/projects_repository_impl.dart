import 'package:portfolio_web/features/projects/data/datasources/projects_remote_datasource.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/domain/repositories/projects_repository.dart';

class ProjectsRepositoryImpl implements ProjectsRepository {
  final ProjectsRemoteDatasource _remoteDatasource;

  const ProjectsRepositoryImpl(this._remoteDatasource);

  @override
  Future<List<Project>> getProjects() async {
    final models = await _remoteDatasource.getProjects();
    final projects = models.map((model) => model.toEntity()).toList();
    projects.sort(
      (first, second) => second.startDate.compareTo(first.startDate),
    );
    return projects;
  }
}
