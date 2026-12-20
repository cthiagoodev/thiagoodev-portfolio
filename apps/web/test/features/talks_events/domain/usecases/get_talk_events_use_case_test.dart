import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';
import 'package:portfolio_web/features/talks_events/domain/repositories/talks_events_repository.dart';
import 'package:portfolio_web/features/talks_events/domain/usecases/get_talk_events_use_case.dart';

class MockTalksEventsRepository extends Mock implements TalksEventsRepository {}

void main() {
  late MockTalksEventsRepository mockRepository;
  late GetTalkEventsUseCase useCase;

  setUp(() {
    mockRepository = MockTalksEventsRepository();
    useCase = GetTalkEventsUseCase(mockRepository);
  });

  group('GetTalkEventsUseCase', () {
    test('call delegates to repository and returns talk events', () async {
      const items = [
        TalkEvent(uuid: '1', title: 'Flutter Conf', startDate: '2026-08-10'),
      ];
      when(() => mockRepository.getTalkEvents()).thenAnswer((_) async => items);

      final result = await useCase();

      expect(result, items);
      verify(() => mockRepository.getTalkEvents()).called(1);
    });
  });
}
