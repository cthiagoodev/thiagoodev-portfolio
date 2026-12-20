import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:portfolio_web/features/skills/domain/entities/skill.dart';

part 'skill_model.freezed.dart';
part 'skill_model.g.dart';

@freezed
abstract class SkillModel with _$SkillModel {
  const SkillModel._();

  const factory SkillModel({
    required String uuid,
    required String label,
    String? url,
    String? imagePath,
  }) = _SkillModel;

  factory SkillModel.fromJson(Map<String, dynamic> json) =>
      _$SkillModelFromJson(json);

  Skill toEntity() {
    final trimmedUrl = url?.trim();
    final trimmedImagePath = imagePath?.trim();

    return Skill(
      uuid: uuid,
      label: label,
      url: trimmedUrl == null || trimmedUrl.isEmpty ? null : trimmedUrl,
      imagePath: trimmedImagePath == null || trimmedImagePath.isEmpty
          ? null
          : trimmedImagePath,
    );
  }
}
