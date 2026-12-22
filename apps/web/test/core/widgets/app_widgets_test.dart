import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_theme.dart';
import 'package:portfolio_web/core/widgets/app_breadcrumb.dart';
import 'package:portfolio_web/core/widgets/app_button.dart';
import 'package:portfolio_web/core/widgets/app_card.dart';
import 'package:portfolio_web/core/widgets/app_chip.dart';
import 'package:portfolio_web/core/widgets/app_cross_link_banner.dart';
import 'package:portfolio_web/core/widgets/app_eyebrow_label.dart';
import 'package:portfolio_web/core/widgets/app_link.dart';
import 'package:portfolio_web/core/widgets/app_page_shell.dart';
import 'package:portfolio_web/core/widgets/app_section_header.dart';

void main() {
  group('Core Design System widgets', () {
    testWidgets('AppButton renders variants and invokes onPressed', (
      tester,
    ) async {
      var primaryTapped = false;
      var secondaryTapped = false;
      var ghostTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: Column(
              children: [
                AppButton(
                  label: 'Primary',
                  onPressed: () => primaryTapped = true,
                ),
                AppButton(
                  label: 'Secondary',
                  variant: AppButtonVariant.secondary,
                  onPressed: () => secondaryTapped = true,
                ),
                AppButton(
                  label: 'Ghost',
                  variant: AppButtonVariant.ghost,
                  onPressed: () => ghostTapped = true,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.tap(find.text('Primary'));
      await tester.tap(find.text('Secondary'));
      await tester.tap(find.text('Ghost'));

      expect(primaryTapped, isTrue);
      expect(secondaryTapped, isTrue);
      expect(ghostTapped, isTrue);
    });

    testWidgets('AppLink renders external arrow and invokes onTap', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: AppLink(
              label: 'GitHub',
              showExternalArrow: true,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );
      await tester.tap(find.text('GitHub ↗'));

      expect(tapped, isTrue);
    });

    testWidgets('AppCard renders child and invokes onTap', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: AppCard(
              onTap: () => tapped = true,
              child: const Text('Card body'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Card body'));

      expect(find.text('Card body'), findsOneWidget);
      expect(tapped, isTrue);
    });

    testWidgets('AppChip renders tones and invokes onTap', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: Row(
              children: [
                AppChip(
                  label: 'Flutter',
                  tone: AppChipTone.accent,
                  onTap: () => tapped = true,
                ),
                const AppChip(label: 'Dart', tone: AppChipTone.muted),
              ],
            ),
          ),
        ),
      );
      await tester.tap(find.text('Flutter'));

      expect(find.text('Flutter'), findsOneWidget);
      expect(find.text('Dart'), findsOneWidget);
      expect(tapped, isTrue);
    });

    testWidgets(
      'AppSectionHeader renders label, heading, description, and action',
      (tester) async {
        var actionTapped = false;

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.dark,
            home: Scaffold(
              body: AppSectionHeader(
                label: '// projetos',
                heading: 'Projetos em destaque',
                description: 'Seleção de projetos.',
                actionLabel: 'Ver todos →',
                onActionTap: () => actionTapped = true,
              ),
            ),
          ),
        );
        await tester.tap(find.text('Ver todos →'));

        expect(find.text('// projetos'), findsOneWidget);
        expect(find.text('Projetos em destaque'), findsOneWidget);
        expect(find.text('Seleção de projetos.'), findsOneWidget);
        expect(actionTapped, isTrue);
      },
    );

    testWidgets(
      'AppBreadcrumb renders items, separator, and taps ancestor segment',
      (tester) async {
        var homeTapped = false;

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.dark,
            home: Scaffold(
              body: AppBreadcrumb(
                items: [
                  AppBreadcrumbItem(
                    label: 'Início',
                    onTap: () => homeTapped = true,
                  ),
                  const AppBreadcrumbItem(label: 'Projetos'),
                ],
              ),
            ),
          ),
        );
        await tester.tap(find.text('Início'));

        expect(find.text('/'), findsOneWidget);
        expect(find.text('Projetos'), findsOneWidget);
        expect(homeTapped, isTrue);
      },
    );

    testWidgets('AppPageShell renders header, breadcrumb, child, and footer', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: AppPageShell(
            header: Text('Header'),
            breadcrumb: Text('Breadcrumb'),
            footer: Text('Footer'),
            child: Text('Body'),
          ),
        ),
      );

      expect(find.text('Header'), findsOneWidget);
      expect(find.text('Breadcrumb'), findsOneWidget);
      expect(find.text('Body'), findsOneWidget);
      expect(find.text('Footer'), findsOneWidget);
    });

    testWidgets('AppCrossLinkBanner renders message and invokes onActionTap', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: AppCrossLinkBanner(
              message: 'Procurando o lado profissional?',
              actionLabel: 'Minha carreira →',
              onActionTap: () => tapped = true,
            ),
          ),
        ),
      );
      await tester.tap(find.text('Minha carreira →'));

      expect(find.text('Procurando o lado profissional?'), findsOneWidget);
      expect(tapped, isTrue);
    });

    testWidgets('AppEyebrowLabel renders editorial label text', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: const Scaffold(body: AppEyebrowLabel('// carreira')),
        ),
      );

      expect(find.text('// carreira'), findsOneWidget);
    });
  });
}
