import 'package:equatable/equatable.dart';

class Education extends Equatable {
  final String uuid;
  final String course;
  final String description;
  final String educationalInstitution;
  final String startDate;
  final String? endDate;

  const Education({
    required this.uuid,
    required this.course,
    required this.description,
    required this.educationalInstitution,
    required this.startDate,
    this.endDate,
  });

  String get institutionInitials {
    final parts = educationalInstitution
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2);
    return parts.map((part) => part[0].toUpperCase()).join();
  }

  @override
  List<Object?> get props => [
    uuid,
    course,
    description,
    educationalInstitution,
    startDate,
    endDate,
  ];
}
