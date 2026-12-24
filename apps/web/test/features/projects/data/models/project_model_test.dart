import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/projects/data/models/project_model.dart';

void main() {
  group('ProjectModel', () {
    test('fromJson and toEntity trim urls, slice dates, and map skills', () {
      final json = {
        'uuid': 'proj-1',
        'name': 'Portfolio',
        'description': 'Web app',
        'url': '  https://thiagoodev.com.br  ',
        'repo_url': '  https://github.com/thiagoodev/portfolio  ',
        'skills': [
          {'label': 'Flutter'},
          {'label': 'Spring Boot'},
        ],
        'created_at': '2025-01-15T10:20:30Z',
        'pushed_at': '2026-03-01T18:00:00Z',
      };

      final model = ProjectModel.fromJson(json);
      final entity = model.toEntity();

      expect(entity.uuid, 'proj-1');
      expect(entity.name, 'Portfolio');
      expect(entity.description, 'Web app');
      expect(entity.url, 'https://thiagoodev.com.br');
      expect(entity.repoUrl, 'https://github.com/thiagoodev/portfolio');
      expect(entity.startDate, '2025-01-15');
      expect(entity.endDate, '2026-03-01');
      expect(entity.skills, ['Flutter', 'Spring Boot']);
    });

    test('toEntity handles blank urls, null skills, and short dates', () {
      const model = ProjectModel(
        uuid: 'proj-2',
        name: 'CLI',
        url: '   ',
        repoUrl: '',
        createdAt: '2024',
      );

      final entity = model.toEntity();

      expect(entity.url, isNull);
      expect(entity.repoUrl, isNull);
      expect(entity.startDate, '2024');
      expect(entity.endDate, isNull);
      expect(entity.skills, isEmpty);
    });
  });
}
