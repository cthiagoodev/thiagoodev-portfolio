// GENERATED CODE - DO NOT MODIFY BY HAND

// coverage:ignore-file

part of 'skill_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SkillModel _$SkillModelFromJson(Map<String, dynamic> json) => _SkillModel(
  uuid: json['uuid'] as String,
  label: json['label'] as String,
  url: json['url'] as String?,
  imagePath: json['image_path'] as String?,
);

Map<String, dynamic> _$SkillModelToJson(_SkillModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'label': instance.label,
      'url': instance.url,
      'image_path': instance.imagePath,
    };
