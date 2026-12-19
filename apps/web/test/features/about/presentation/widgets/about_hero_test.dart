import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_hero.dart';

void main() {
  group('AboutHero', () {
    const about = About(
      uuid: '11111111-1111-1111-1111-111111111111',
      name: 'Thiago Sousa',
      description: 'Engenheiro de Software apaixonado por tecnologia.',
    );

    testWidgets('renders brand title, description, actions, and initials', (
      tester,
    ) async {
      var aboutTapped = false;
      var careerTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AboutHero(
              about: about,
              onAboutTap: () => aboutTapped = true,
              onCareerTap: () => careerTapped = true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Me conheça melhor'));
      await tester.tap(find.text('Minha carreira'));

      expect(
        find.text('thiagoodev.com.br_', findRichText: true),
        findsOneWidget,
      );
      expect(
        find.text('Engenheiro de Software apaixonado por tecnologia.'),
        findsOneWidget,
      );
      expect(find.text('TS'), findsOneWidget);
      expect(aboutTapped, isTrue);
      expect(careerTapped, isTrue);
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
            body: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: AboutHero(about: about),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('thiagoodev.com.br_', findRichText: true),
        findsOneWidget,
      );
      expect(find.text('TS'), findsOneWidget);
    });
  });
}
