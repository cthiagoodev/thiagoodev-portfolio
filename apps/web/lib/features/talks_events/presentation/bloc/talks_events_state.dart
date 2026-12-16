import 'package:equatable/equatable.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';

sealed class TalksEventsState extends Equatable {
  const TalksEventsState();

  @override
  List<Object?> get props => [];
}

final class TalksEventsInitial extends TalksEventsState {
  const TalksEventsInitial();
}

final class TalksEventsLoading extends TalksEventsState {
  const TalksEventsLoading();
}

final class TalksEventsLoaded extends TalksEventsState {
  final List<TalkEvent> items;

  const TalksEventsLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

final class TalksEventsError extends TalksEventsState {
  final String message;

  const TalksEventsError(this.message);

  @override
  List<Object?> get props => [message];
}
