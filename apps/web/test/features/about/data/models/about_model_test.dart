import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/about/data/models/about_model.dart';
import 'package:portfolio_web/features/about/domain/entities/about_interest.dart';

void main() {
  group('AboutModel', () {
    test('fromJson and toEntity map and trim avatar and profileImage', () {
      final json = {
        'uuid': 'about-1',
        'name': 'Thiago Sousa',
        'phone': '+55 85 99999-9999',
        'description': 'Engenheiro',
        'text': 'Bio completa',
        'avatar': '  https://example.com/avatar.png  ',
        'profile_image': '  https://example.com/profile.png  ',
      };
      const interests = [
        AboutInterest(
          title: 'Música',
          description: 'Lo-fi',
          icon: AboutInterestIcon.music,
        ),
      ];

      final model = AboutModel.fromJson(json);
      final entity = model.toEntity(interests: interests);

      expect(entity.uuid, 'about-1');
      expect(entity.name, 'Thiago Sousa');
      expect(entity.phone, '+55 85 99999-9999');
      expect(entity.description, 'Engenheiro');
      expect(entity.text, 'Bio completa');
      expect(entity.avatar, 'https://example.com/avatar.png');
      expect(entity.profileImage, 'https://example.com/profile.png');
      expect(entity.interests, interests);
    });

    test('toEntity converts blank avatar and profileImage to null', () {
      const model = AboutModel(
        uuid: 'about-1',
        name: 'Thiago',
        avatar: '   ',
        profileImage: '',
      );

      final entity = model.toEntity();

      expect(entity.avatar, isNull);
      expect(entity.profileImage, isNull);
      expect(entity.interests, isEmpty);
    });
  });
}
