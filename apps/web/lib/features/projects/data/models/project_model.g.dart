// GENERATED CODE - DO NOT MODIFY BY HAND

// coverage:ignore-file

part of 'project_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProjectSkillModel _$ProjectSkillModelFromJson(Map<String, dynamic> json) =>
    _ProjectSkillModel(label: json['label'] as String);

Map<String, dynamic> _$ProjectSkillModelToJson(_ProjectSkillModel instance) =>
    <String, dynamic>{'label': instance.label};

_ProjectModel _$ProjectModelFromJson(Map<String, dynamic> json) =>
    _ProjectModel(
      uuid: json['uuid'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      url: json['url'] as String?,
      repoUrl: json['repo_url'] as String?,
      skills: (json['skills'] as List<dynamic>?)
          ?.map((e) => ProjectSkillModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      pushedAt: json['pushed_at'] as String?,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$ProjectModelToJson(_ProjectModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'name': instance.name,
      'description': instance.description,
      'url': instance.url,
      'repo_url': instance.repoUrl,
      'skills': instance.skills,
      'pushed_at': instance.pushedAt,
      'created_at': instance.createdAt,
    };
