import 'package:equatable/equatable.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event_link.dart';

class TalkEvent extends Equatable {
  final String uuid;
  final String title;
  final String? description;
  final String? location;
  final String startDate;
  final String? endDate;
  final String? imageUrl;
  final List<TalkEventLink> links;

  const TalkEvent({
    required this.uuid,
    required this.title,
    this.description,
    this.location,
    required this.startDate,
    this.endDate,
    this.imageUrl,
    this.links = const [],
  });

  @override
  List<Object?> get props => [
    uuid,
    title,
    description,
    location,
    startDate,
    endDate,
    imageUrl,
    links,
  ];
}
