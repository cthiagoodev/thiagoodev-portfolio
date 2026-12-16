import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/skills/data/models/skill_model.dart';

class SkillsRemoteDatasource {
  final HttpClient _httpClient;

  const SkillsRemoteDatasource(this._httpClient);

  Future<List<SkillModel>> getSkills() async {
    final response = await _httpClient.get<List<dynamic>>('/skills');
    final data = response.data;
    if (data == null) {
      return const [];
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map(SkillModel.fromJson)
        .toList();
  }
}
