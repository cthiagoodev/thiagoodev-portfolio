import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/presentation/widgets/projects_section.dart';

void main() {
  group('ProjectsSection', () {
    testWidgets('renders empty state message when projects are empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: ProjectsSection(projects: [])),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Meus Projetos'), findsOneWidget);
      expect(
        find.text('Não há projetos disponíveis no momento.'),
        findsOneWidget,
      );
    });

    testWidgets('renders project cards with skills and opens tapped url', (
      tester,
    ) async {
      final openedUris = <Uri>[];
      const projects = [
        Project(
          uuid: '1',
          name: 'Portfolio Web',
          description: 'Migracao para Flutter Web',
          url: 'https://github.com/thiagoodev/portfolio',
          startDate: '2026-01-15',
          skills: ['Flutter', 'Dart'],
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: ProjectsSection(
                projects: projects,
                onOpenUrl: (uri) async => openedUris.add(uri),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byType(IconButton));
      await tester.pump();

      expect(find.text('Portfolio Web'), findsOneWidget);
      expect(find.text('Migracao para Flutter Web'), findsOneWidget);
      expect(find.text('Jan. de 2026 – Atual'), findsOneWidget);
      expect(find.text('Flutter'), findsOneWidget);
      expect(find.text('Dart'), findsOneWidget);
      expect(openedUris, [
        Uri.parse('https://github.com/thiagoodev/portfolio'),
      ]);
    });
  });
}
