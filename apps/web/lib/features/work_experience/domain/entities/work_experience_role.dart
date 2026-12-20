import 'package:equatable/equatable.dart';

class WorkExperienceRole extends Equatable {
  final String uuid;
  final String role;
  final String description;
  final String startDate;
  final String? endDate;

  const WorkExperienceRole({
    required this.uuid,
    required this.role,
    required this.description,
    required this.startDate,
    this.endDate,
  });

  @override
  List<Object?> get props => [uuid, role, description, startDate, endDate];
}
