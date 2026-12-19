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

      expect(find.text('// projetos'), findsOneWidget);
      expect(find.text('Projetos em destaque'), findsOneWidget);
      expect(
        find.text('Não há projetos disponíveis no momento.'),
        findsOneWidget,
      );
    });

    testWidgets(
      'renders project cards with featured badge, skills, and footer links',
      (tester) async {
        final openedUris = <Uri>[];
        const projects = [
          Project(
            uuid: '1',
            name: 'Portfolio Web',
            description: 'Migracao para Flutter Web',
            url: 'https://thiagoodev.com.br',
            repoUrl: 'https://github.com/thiagoodev/portfolio',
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
        await tester.tap(find.text('Site / App ↗'));
        await tester.tap(find.text('Repositório ↗'));
        await tester.pump();

        expect(find.text('Portfolio Web'), findsOneWidget);
        expect(find.text('Destaque'), findsOneWidget);
        expect(find.text('Migracao para Flutter Web'), findsOneWidget);
        expect(find.text('Flutter'), findsOneWidget);
        expect(find.text('Dart'), findsOneWidget);
        expect(openedUris, [
          Uri.parse('https://thiagoodev.com.br'),
          Uri.parse('https://github.com/thiagoodev/portfolio'),
        ]);
      },
    );

    testWidgets(
      'limits visible projects to maxItems and invokes onViewAllTap',
      (tester) async {
        var tapped = false;
        final projects = [
          for (var i = 1; i <= 6; i++)
            Project(
              uuid: '$i',
              name: 'Projeto $i',
              description: 'Descrição $i',
              startDate: '2026-01-0$i',
              skills: const ['Flutter'],
            ),
        ];

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: ProjectsSection(
                  projects: projects,
                  maxItems: 5,
                  onViewAllTap: () => tapped = true,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Ver todos →'));
        await tester.pump();

        for (var i = 1; i <= 5; i++) {
          expect(find.text('Projeto $i'), findsOneWidget);
        }
        expect(find.text('Projeto 6'), findsNothing);
        expect(tapped, isTrue);
      },
    );
  });
}
