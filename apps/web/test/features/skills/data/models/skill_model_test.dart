import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/skills/data/models/skill_model.dart';

void main() {
  group('SkillModel', () {
    test('fromJson and toEntity trim non-empty url', () {
      final json = {
        'uuid': 'skill-1',
        'label': 'Flutter',
        'url': '  https://flutter.dev  ',
      };

      final model = SkillModel.fromJson(json);
      final entity = model.toEntity();

      expect(entity.uuid, 'skill-1');
      expect(entity.label, 'Flutter');
      expect(entity.url, 'https://flutter.dev');
    });

    test('toEntity converts blank url to null', () {
      const model = SkillModel(uuid: 'skill-2', label: 'Dart', url: '   ');

      final entity = model.toEntity();

      expect(entity.url, isNull);
    });
  });
}
