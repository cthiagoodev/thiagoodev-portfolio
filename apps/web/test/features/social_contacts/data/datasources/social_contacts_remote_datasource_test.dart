import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/core/network/response.dart';
import 'package:portfolio_web/features/social_contacts/data/datasources/social_contacts_remote_datasource.dart';
import 'package:portfolio_web/features/social_contacts/data/models/social_contact_model.dart';

class MockHttpClient extends Mock implements HttpClient {}

void main() {
  late MockHttpClient mockHttpClient;
  late SocialContactsRemoteDatasource datasource;

  setUp(() {
    mockHttpClient = MockHttpClient();
    datasource = SocialContactsRemoteDatasource(mockHttpClient);
  });

  group('SocialContactsRemoteDatasource', () {
    test(
      'getSocialContacts returns parsed models when response has list',
      () async {
        const response = Response<List<dynamic>>(
          statusCode: 200,
          data: [
            {
              'uuid': '1',
              'label': 'GitHub',
              'url': 'https://github.com/thiagoodev',
              'image_path': null,
            },
            {
              'uuid': '2',
              'label': 'LinkedIn',
              'url': 'https://linkedin.com/in/thiagoodev',
            },
          ],
        );
        when(() => mockHttpClient.get<List<dynamic>>('/social-contacts'))
            .thenAnswer((_) async => response);

        final result = await datasource.getSocialContacts();

        expect(result, const [
          SocialContactModel(
            uuid: '1',
            label: 'GitHub',
            url: 'https://github.com/thiagoodev',
          ),
          SocialContactModel(
            uuid: '2',
            label: 'LinkedIn',
            url: 'https://linkedin.com/in/thiagoodev',
          ),
        ]);
      },
    );

    test(
      'getSocialContacts returns empty list when response data is null',
      () async {
        const response = Response<List<dynamic>>(statusCode: 200, data: null);
        when(() => mockHttpClient.get<List<dynamic>>('/social-contacts'))
            .thenAnswer((_) async => response);

        final result = await datasource.getSocialContacts();

        expect(result, isEmpty);
      },
    );
  });
}
