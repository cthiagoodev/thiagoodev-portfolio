import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/social_contacts/data/models/social_contact_model.dart';

class SocialContactsRemoteDatasource {
  final HttpClient _httpClient;

  const SocialContactsRemoteDatasource(this._httpClient);

  Future<List<SocialContactModel>> getSocialContacts() async {
    final response = await _httpClient.get<List<dynamic>>('/social-contacts');
    final data = response.data;
    if (data == null) {
      return const [];
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map(SocialContactModel.fromJson)
        .toList();
  }
}
