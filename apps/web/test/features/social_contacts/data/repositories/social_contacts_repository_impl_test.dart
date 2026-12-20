import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/social_contacts/data/datasources/social_contacts_remote_datasource.dart';
import 'package:portfolio_web/features/social_contacts/data/models/social_contact_model.dart';
import 'package:portfolio_web/features/social_contacts/data/repositories/social_contacts_repository_impl.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';

class MockSocialContactsRemoteDatasource extends Mock
    implements SocialContactsRemoteDatasource {}

void main() {
  late MockSocialContactsRemoteDatasource mockDatasource;
  late SocialContactsRepositoryImpl repository;

  setUp(() {
    mockDatasource = MockSocialContactsRemoteDatasource();
    repository = SocialContactsRepositoryImpl(mockDatasource);
  });

  group('SocialContactsRepositoryImpl', () {
    test(
      'filters invalid items and sorts contacts by SocialIcon order',
      () async {
        when(() => mockDatasource.getSocialContacts()).thenAnswer(
          (_) async => const [
            SocialContactModel(
              uuid: '1',
              label: 'Email',
              url: 'mailto:thiago@example.com',
            ),
            SocialContactModel(
              uuid: '2',
              label: 'Unknown',
              url: 'https://unknown.com',
            ),
            SocialContactModel(uuid: '3', label: 'GitHub', url: '   '),
            SocialContactModel(
              uuid: '4',
              label: 'GitHub',
              url: 'https://github.com/thiagoodev',
            ),
          ],
        );

        final result = await repository.getSocialContacts();

        expect(result, const [
          SocialContact(
            uuid: '4',
            name: 'GitHub',
            url: 'https://github.com/thiagoodev',
            icon: SocialIcon.github,
          ),
          SocialContact(
            uuid: '1',
            name: 'Email',
            url: 'mailto:thiago@example.com',
            icon: SocialIcon.email,
          ),
        ]);
      },
    );
  });
}
