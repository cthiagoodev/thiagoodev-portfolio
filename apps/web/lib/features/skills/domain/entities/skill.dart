import 'package:equatable/equatable.dart';

class Skill extends Equatable {
  final String uuid;
  final String label;
  final String? url;

  const Skill({required this.uuid, required this.label, this.url});

  @override
  List<Object?> get props => [uuid, label, url];
}
