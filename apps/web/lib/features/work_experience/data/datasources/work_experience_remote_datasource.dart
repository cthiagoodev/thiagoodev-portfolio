import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/work_experience/data/models/work_experience_model.dart';

class WorkExperienceRemoteDatasource {
  final HttpClient _httpClient;

  const WorkExperienceRemoteDatasource(this._httpClient);

  Future<List<WorkExperienceModel>> getWorkExperiences() async {
    final response = await _httpClient.get<List<dynamic>>('/work-experiences');
    final data = response.data;
    if (data == null) {
      return const [];
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map(WorkExperienceModel.fromJson)
        .toList();
  }
}
