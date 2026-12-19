import 'package:equatable/equatable.dart';

class Project extends Equatable {
  final String uuid;
  final String name;
  final String? description;
  final String? url;
  final String? repoUrl;
  final String startDate;
  final String? endDate;
  final List<String> skills;

  const Project({
    required this.uuid,
    required this.name,
    this.description,
    this.url,
    this.repoUrl,
    required this.startDate,
    this.endDate,
    this.skills = const [],
  });

  @override
  List<Object?> get props => [
    uuid,
    name,
    description,
    url,
    repoUrl,
    startDate,
    endDate,
    skills,
  ];
}
