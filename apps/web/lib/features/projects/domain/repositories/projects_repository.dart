import 'package:portfolio_web/features/projects/domain/entities/project.dart';

abstract interface class ProjectsRepository {
  Future<List<Project>> getProjects();
}
