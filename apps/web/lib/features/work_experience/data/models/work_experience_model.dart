import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_role.dart';

part 'work_experience_model.freezed.dart';
part 'work_experience_model.g.dart';

@freezed
abstract class WorkExperienceModel with _$WorkExperienceModel {
  const WorkExperienceModel._();

  const factory WorkExperienceModel({
    required String uuid,
    required String role,
    required String description,
    required String company,
    required String startDate,
    String? endDate,
  }) = _WorkExperienceModel;

  factory WorkExperienceModel.fromJson(Map<String, dynamic> json) =>
      _$WorkExperienceModelFromJson(json);

  WorkExperienceRole toRoleEntity() {
    return WorkExperienceRole(
      uuid: uuid,
      role: role,
      description: description,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
