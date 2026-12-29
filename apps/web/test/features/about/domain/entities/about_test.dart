import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';

void main() {
  group('About', () {
    test('firstName extracts first non-empty token', () {
      const about = About(uuid: '1', name: '  Thiago   Sousa  ');

      expect(about.firstName, 'Thiago');
    });

    test('firstName returns empty string when name is blank', () {
      const about = About(uuid: '1', name: '   ');

      expect(about.firstName, '');
    });

    test('initials returns uppercase initials of first two words', () {
      const about = About(uuid: '1', name: 'thiago sousa silva');

      expect(about.initials, 'TS');
    });

    test('initials returns single letter for single-word name', () {
      const about = About(uuid: '1', name: 'thiago');

      expect(about.initials, 'T');
    });

    test('supports value equality via Equatable', () {
      const first = About(uuid: '1', name: 'Thiago');
      const second = About(uuid: '1', name: 'Thiago');

      expect(first, second);
    });
  });
}
