import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event_link.dart';
import 'package:portfolio_web/features/talks_events/presentation/widgets/talks_events_section.dart';

void main() {
  group('TalksEventsSection', () {
    testWidgets('renders empty state message when items are empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: TalksEventsSection(items: [])),
        ),
      );

      expect(find.text('Palestras & Eventos'), findsOneWidget);
      expect(
        find.text('Não há palestras ou eventos disponíveis no momento.'),
        findsOneWidget,
      );
    });

    testWidgets('renders timeline items, replaces count, and opens link', (
      tester,
    ) async {
      final openedUris = <Uri>[];
      const items = [
        TalkEvent(
          uuid: '1',
          title: 'Arquitetura Limpa no Flutter',
          location: 'São Paulo, SP',
          description: 'Palestra sobre camadas e testes.',
          startDate: '2026-08-10',
          links: [
            TalkEventLink(
              label: 'Slides',
              url: 'https://slides.example.com/flutter',
            ),
          ],
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: TalksEventsSection(
                text: 'Participei de {count} evento.',
                items: items,
                onOpenUrl: (uri) async => openedUris.add(uri),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Slides'));
      await tester.pump();

      expect(find.text('Participei de 1 evento.'), findsOneWidget);
      expect(find.text('10 de ago. de 2026'), findsOneWidget);
      expect(find.text('Arquitetura Limpa no Flutter'), findsOneWidget);
      expect(find.text('São Paulo, SP'), findsOneWidget);
      expect(find.text('Palestra sobre camadas e testes.'), findsOneWidget);
      expect(openedUris, [Uri.parse('https://slides.example.com/flutter')]);
    });
  });
}
