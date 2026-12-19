import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_role.dart';
import 'package:portfolio_web/features/work_experience/presentation/widgets/work_experience_section.dart';

void main() {
  group('WorkExperienceSection', () {
    testWidgets('renders empty state message when items are empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: WorkExperienceSection(items: [])),
        ),
      );

      expect(
        find.text('Não há experiências profissionais disponíveis no momento.'),
        findsOneWidget,
      );
    });

    testWidgets('expands company item on tap to reveal role description', (
      tester,
    ) async {
      const items = [
        WorkExperienceGroup(
          company: 'Acme Tech',
          roles: [
            WorkExperienceRole(
              uuid: '1',
              role: 'Engenheiro de Software',
              description: 'Arquitetura de APIs REST.',
              startDate: '2024-01-01',
            ),
          ],
        ),
      ];

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: WorkExperienceSection(items: items)),
        ),
      );

      expect(find.text('Arquitetura de APIs REST.'), findsNothing);

      await tester.tap(find.text('Acme Tech'));
      await tester.pumpAndSettle();

      expect(find.text('Atual'), findsOneWidget);
      expect(find.text('Jan. de 2024 – Atual'), findsWidgets);
      expect(find.text('Arquitetura de APIs REST.'), findsOneWidget);
    });
  });
}
