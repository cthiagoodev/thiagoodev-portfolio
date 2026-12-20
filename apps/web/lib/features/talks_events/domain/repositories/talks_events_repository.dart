import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';

abstract interface class TalksEventsRepository {
  Future<List<TalkEvent>> getTalkEvents();
}
