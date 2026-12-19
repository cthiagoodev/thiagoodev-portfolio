import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';
import 'package:portfolio_web/features/talks_events/domain/repositories/talks_events_repository.dart';

class GetTalkEventsUseCase {
  final TalksEventsRepository _repository;

  const GetTalkEventsUseCase(this._repository);

  Future<List<TalkEvent>> call() => _repository.getTalkEvents();
}
