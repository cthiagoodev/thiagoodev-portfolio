import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/education/data/models/education_model.dart';

void main() {
  group('EducationModel', () {
    test('fromJson and toEntity map all fields', () {
      final json = {
        'uuid': 'edu-1',
        'course': 'Sistemas de Informação',
        'description': 'Graduação',
        'educational_institution': 'UFC',
        'start_date': '2018-02-01',
        'end_date': '2022-12-01',
      };

      final model = EducationModel.fromJson(json);
      final entity = model.toEntity();

      expect(entity.uuid, 'edu-1');
      expect(entity.course, 'Sistemas de Informação');
      expect(entity.description, 'Graduação');
      expect(entity.educationalInstitution, 'UFC');
      expect(entity.startDate, '2018-02-01');
      expect(entity.endDate, '2022-12-01');
    });
  });
}
