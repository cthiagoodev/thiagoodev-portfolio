import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/social_contacts/data/models/social_contact_model.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';

void main() {
  group('SocialContactModel', () {
    test('fromJson and toEntity trim label/url and resolve icon', () {
      final json = {
        'uuid': 'social-1',
        'label': '  GitHub  ',
        'url': '  https://github.com/thiagoodev  ',
        'image_path': '/icons/github.svg',
      };

      final model = SocialContactModel.fromJson(json);
      final entity = model.toEntity();

      expect(entity, isNotNull);
      expect(entity!.uuid, 'social-1');
      expect(entity.name, 'GitHub');
      expect(entity.url, 'https://github.com/thiagoodev');
      expect(entity.icon, SocialIcon.github);
      expect(entity.navbar, isTrue);
      expect(entity.imagePath, '/icons/github.svg');
    });

    test('toEntity returns null when icon is unknown or url is blank', () {
      const unknownIcon = SocialContactModel(
        uuid: 'social-2',
        label: 'Instagram',
        url: 'https://instagram.com',
      );
      const blankUrl = SocialContactModel(
        uuid: 'social-3',
        label: 'GitHub',
        url: '   ',
      );

      expect(unknownIcon.toEntity(), isNull);
      expect(blankUrl.toEntity(), isNull);
    });
  });
}
