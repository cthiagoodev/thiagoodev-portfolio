import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/about/data/models/about_model.dart';

class AboutRemoteDatasource {
  final HttpClient _httpClient;

  const AboutRemoteDatasource(this._httpClient);

  Future<AboutModel?> getAbout() async {
    final response = await _httpClient.get<Map<String, dynamic>>('/about');
    final data = response.data;
    if (data == null) {
      return null;
    }

    final model = AboutModel.fromJson(data);
    if (model.name.trim().isEmpty) {
      return null;
    }

    return model;
  }
}
