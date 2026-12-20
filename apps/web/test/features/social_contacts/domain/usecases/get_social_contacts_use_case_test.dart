import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';
import 'package:portfolio_web/features/social_contacts/domain/repositories/social_contacts_repository.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';

class MockSocialContactsRepository extends Mock
    implements SocialContactsRepository {}

void main() {
  late MockSocialContactsRepository mockRepository;
  late GetSocialContactsUseCase useCase;

  setUp(() {
    mockRepository = MockSocialContactsRepository();
    useCase = GetSocialContactsUseCase(mockRepository);
  });

  group('GetSocialContactsUseCase', () {
    test('call delegates to repository and returns contacts', () async {
      const contacts = [
        SocialContact(
          uuid: '1',
          name: 'GitHub',
          url: 'https://github.com/thiagoodev',
          icon: SocialIcon.github,
        ),
      ];
      when(() => mockRepository.getSocialContacts())
          .thenAnswer((_) async => contacts);

      final result = await useCase();

      expect(result, contacts);
      verify(() => mockRepository.getSocialContacts()).called(1);
    });
  });
}
