import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/education/domain/entities/education.dart';

void main() {
  group('Education', () {
    test('institutionInitials extracts first two uppercase initials', () {
      const education = Education(
        uuid: '1',
        course: 'Ciência da Computação',
        description: 'Bacharelado',
        educationalInstitution: 'universidade federal do ceará',
        startDate: '2018-01-01',
      );

      expect(education.institutionInitials, 'UF');
    });

    test(
      'institutionInitials returns empty string when institution is blank',
      () {
        const education = Education(
          uuid: '1',
          course: 'Curso',
          description: 'Desc',
          educationalInstitution: '   ',
          startDate: '2018-01-01',
        );

        expect(education.institutionInitials, '');
      },
    );

    test('supports value equality via Equatable', () {
      const first = Education(
        uuid: '1',
        course: 'Curso',
        description: 'Desc',
        educationalInstitution: 'UFC',
        startDate: '2018-01-01',
      );
      const second = Education(
        uuid: '1',
        course: 'Curso',
        description: 'Desc',
        educationalInstitution: 'UFC',
        startDate: '2018-01-01',
      );

      expect(first, second);
    });
  });
}
