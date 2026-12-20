import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_section.dart';

void main() {
  testWidgets('AboutSection renders heading and summary', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AboutSection(
            heading: 'Sobre',
            summary: 'Desenvolvedor focado em arquitetura limpa.',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sobre'), findsOneWidget);
    expect(
      find.text('Desenvolvedor focado em arquitetura limpa.'),
      findsOneWidget,
    );
  });
}
