import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/work_experience/data/models/work_experience_model.dart';

void main() {
  group('WorkExperienceModel', () {
    test('fromJson and toRoleEntity map all fields', () {
      final json = {
        'uuid': 'work-1',
        'role': 'Senior Flutter Engineer',
        'description': 'Desenvolvimento web',
        'company': 'Acme',
        'start_date': '2023-01-01',
        'end_date': '2025-06-01',
      };

      final model = WorkExperienceModel.fromJson(json);
      final role = model.toRoleEntity();

      expect(model.company, 'Acme');
      expect(role.uuid, 'work-1');
      expect(role.role, 'Senior Flutter Engineer');
      expect(role.description, 'Desenvolvimento web');
      expect(role.startDate, '2023-01-01');
      expect(role.endDate, '2025-06-01');
    });
  });
}
