import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';
import 'package:portfolio_web/features/talks_events/domain/usecases/get_talk_events_use_case.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_cubit.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_state.dart';

class MockGetTalkEventsUseCase extends Mock implements GetTalkEventsUseCase {}

void main() {
  late MockGetTalkEventsUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetTalkEventsUseCase();
  });

  group('TalksEventsCubit', () {
    const items = [
      TalkEvent(uuid: '1', title: 'Flutter Conf', startDate: '2026-08-10'),
    ];

    test('initial state is TalksEventsInitial', () {
      final cubit = TalksEventsCubit(mockUseCase);

      expect(cubit.state, const TalksEventsInitial());
    });

    blocTest<TalksEventsCubit, TalksEventsState>(
      'emits [TalksEventsLoading, TalksEventsLoaded] when load succeeds',
      build: () {
        when(() => mockUseCase()).thenAnswer((_) async => items);
        return TalksEventsCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const TalksEventsLoading(),
        const TalksEventsLoaded(items),
      ],
    );

    blocTest<TalksEventsCubit, TalksEventsState>(
      'emits [TalksEventsLoading, TalksEventsError] when load throws',
      build: () {
        when(() => mockUseCase()).thenThrow(Exception('API failure'));
        return TalksEventsCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const TalksEventsLoading(),
        isA<TalksEventsError>().having(
          (state) => state.message,
          'message',
          contains('API failure'),
        ),
      ],
    );
  });
}
