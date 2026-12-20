import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/talks_events/data/repositories/talks_events_repository_impl.dart';

void main() {
  test('TalksEventsRepositoryImpl returns empty list', () async {
    const repository = TalksEventsRepositoryImpl();

    final result = await repository.getTalkEvents();

    expect(result, isEmpty);
  });
}
