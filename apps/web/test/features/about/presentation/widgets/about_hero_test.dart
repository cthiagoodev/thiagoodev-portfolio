import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_hero.dart';

void main() {
  group('AboutHero', () {
    const about = About(
      uuid: '11111111-1111-1111-1111-111111111111',
      name: 'Thiago Sousa',
      description: 'Engenheiro de Software Full Stack',
    );

    testWidgets('renders greeting, description, and initials', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: AboutHero(about: about)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Olá, eu sou Thiago'), findsOneWidget);
      expect(find.text('Engenheiro de Software Full Stack'), findsOneWidget);
      expect(find.text('TS'), findsOneWidget);
    });

    testWidgets('renders without overflow on compact mobile width', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: EdgeInsets.all(16),
              child: AboutHero(about: about),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Olá, eu sou Thiago'), findsOneWidget);
      expect(find.text('TS'), findsOneWidget);
    });
  });
}
