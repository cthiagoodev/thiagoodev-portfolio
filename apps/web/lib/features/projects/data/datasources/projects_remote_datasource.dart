import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/projects/data/models/project_model.dart';

class ProjectsRemoteDatasource {
  final HttpClient _httpClient;

  const ProjectsRemoteDatasource(this._httpClient);

  Future<List<ProjectModel>> getProjects() async {
    final response = await _httpClient.get<List<dynamic>>('/projects');
    final data = response.data;
    if (data == null) {
      return const [];
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map(ProjectModel.fromJson)
        .toList();
  }
}
