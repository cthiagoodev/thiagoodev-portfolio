import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/skills/domain/entities/skill.dart';
import 'package:portfolio_web/features/skills/presentation/widgets/skills_section.dart';

void main() {
  group('SkillsSection', () {
    testWidgets('renders empty state message when skills are empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: SkillsSection(skills: [])),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Habilidades'), findsOneWidget);
      expect(
        find.text('Não há habilidades disponíveis no momento.'),
        findsOneWidget,
      );
    });

    testWidgets('renders skill badges and opens tapped url', (tester) async {
      final openedUris = <Uri>[];
      const skills = [
        Skill(uuid: '1', label: 'Flutter', url: 'https://flutter.dev'),
        Skill(uuid: '2', label: 'Dart'),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillsSection(
              skills: skills,
              onOpenUrl: (uri) async => openedUris.add(uri),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Flutter'));
      await tester.pump();

      expect(find.text('Flutter'), findsOneWidget);
      expect(find.text('Dart'), findsOneWidget);
      expect(openedUris, [Uri.parse('https://flutter.dev')]);
    });
  });
}
