import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:portfolio_web/features/education/domain/entities/education.dart';

part 'education_model.freezed.dart';
part 'education_model.g.dart';

@freezed
abstract class EducationModel with _$EducationModel {
  const EducationModel._();

  const factory EducationModel({
    required String uuid,
    required String course,
    required String description,
    required String educationalInstitution,
    required String startDate,
    String? endDate,
  }) = _EducationModel;

  factory EducationModel.fromJson(Map<String, dynamic> json) =>
      _$EducationModelFromJson(json);

  Education toEntity() {
    return Education(
      uuid: uuid,
      course: course,
      description: description,
      educationalInstitution: educationalInstitution,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
