import 'package:equatable/equatable.dart';

class TalkEventLink extends Equatable {
  final String label;
  final String url;

  const TalkEventLink({required this.label, required this.url});

  @override
  List<Object?> get props => [label, url];
}
