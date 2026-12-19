import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/education/data/models/education_model.dart';

class EducationRemoteDatasource {
  final HttpClient _httpClient;

  const EducationRemoteDatasource(this._httpClient);

  Future<List<EducationModel>> getEducations() async {
    final response = await _httpClient.get<List<dynamic>>('/educations');
    final data = response.data;
    if (data == null) {
      return const [];
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map(EducationModel.fromJson)
        .toList();
  }
}
