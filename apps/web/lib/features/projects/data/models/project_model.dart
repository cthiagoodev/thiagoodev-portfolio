import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';

part 'project_model.freezed.dart';
part 'project_model.g.dart';

@freezed
abstract class ProjectSkillModel with _$ProjectSkillModel {
  const factory ProjectSkillModel({required String label}) = _ProjectSkillModel;

  factory ProjectSkillModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectSkillModelFromJson(json);
}

@freezed
abstract class ProjectModel with _$ProjectModel {
  const ProjectModel._();

  const factory ProjectModel({
    required String uuid,
    required String name,
    String? description,
    String? url,
    String? repoUrl,
    List<ProjectSkillModel>? skills,
    String? pushedAt,
    required String createdAt,
  }) = _ProjectModel;

  factory ProjectModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectModelFromJson(json);

  Project toEntity() {
    final trimmedUrl = url?.trim();
    final trimmedRepoUrl = repoUrl?.trim();
    final resolvedUrl = trimmedUrl != null && trimmedUrl.isNotEmpty
        ? trimmedUrl
        : (trimmedRepoUrl != null && trimmedRepoUrl.isNotEmpty
              ? trimmedRepoUrl
              : null);

    return Project(
      uuid: uuid,
      name: name,
      description: description,
      url: resolvedUrl,
      startDate: _sliceDate(createdAt),
      endDate: pushedAt != null ? _sliceDate(pushedAt!) : null,
      skills: (skills ?? const []).map((skill) => skill.label).toList(),
    );
  }

  static String _sliceDate(String value) {
    return value.length >= 10 ? value.substring(0, 10) : value;
  }
}
