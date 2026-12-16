import 'package:equatable/equatable.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_role.dart';

class WorkExperienceGroup extends Equatable {
  final String company;
  final List<WorkExperienceRole> roles;

  const WorkExperienceGroup({required this.company, required this.roles});

  String get companyInitials {
    final parts = company
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2);
    return parts.map((part) => part[0].toUpperCase()).join();
  }

  @override
  List<Object?> get props => [company, roles];
}
