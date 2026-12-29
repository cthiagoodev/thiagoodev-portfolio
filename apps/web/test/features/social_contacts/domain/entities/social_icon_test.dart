import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';

void main() {
  group('SocialIcon.fromLabel', () {
    test('matches exact icon name case-insensitively with whitespace', () {
      expect(SocialIcon.fromLabel('  GitHub  '), SocialIcon.github);
      expect(SocialIcon.fromLabel('LINKEDIN'), SocialIcon.linkedin);
      expect(SocialIcon.fromLabel('x'), SocialIcon.x);
      expect(SocialIcon.fromLabel('YouTube'), SocialIcon.youtube);
      expect(SocialIcon.fromLabel('email'), SocialIcon.email);
    });

    test('matches when label contains icon name', () {
      expect(SocialIcon.fromLabel('Meu GitHub'), SocialIcon.github);
      expect(SocialIcon.fromLabel('Perfil LinkedIn'), SocialIcon.linkedin);
    });

    test('returns null for blank or unknown labels', () {
      expect(SocialIcon.fromLabel('   '), isNull);
      expect(SocialIcon.fromLabel('instagram'), isNull);
    });
  });
}
