import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/education/domain/entities/education.dart';
import 'package:portfolio_web/features/education/presentation/widgets/education_section.dart';

void main() {
  group('EducationSection', () {
    testWidgets('renders empty state message when items are empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: EducationSection(items: [])),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Formação'), findsOneWidget);
      expect(
        find.text('Não há informações de formação disponíveis no momento.'),
        findsOneWidget,
      );
    });

    testWidgets(
      'renders education cards with institution, course, and formatted period',
      (tester) async {
        const items = [
          Education(
            uuid: '1',
            course: 'Ciencia da Computacao',
            description: 'Bacharelado',
            educationalInstitution: 'Universidade Federal',
            startDate: '2020-02-01',
          ),
        ];

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(body: EducationSection(items: items)),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('// formação'), findsOneWidget);
        expect(find.text('Universidade Federal'), findsOneWidget);
        expect(find.text('Ciencia da Computacao'), findsOneWidget);
        expect(find.text('Bacharelado'), findsOneWidget);
        expect(find.text('Fev. de 2020 - Atual'), findsOneWidget);
      },
    );
  });
}
