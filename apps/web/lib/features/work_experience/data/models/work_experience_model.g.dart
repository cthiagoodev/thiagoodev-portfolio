// GENERATED CODE - DO NOT MODIFY BY HAND

// coverage:ignore-file

part of 'work_experience_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkExperienceModel _$WorkExperienceModelFromJson(Map<String, dynamic> json) =>
    _WorkExperienceModel(
      uuid: json['uuid'] as String,
      role: json['role'] as String,
      description: json['description'] as String,
      company: json['company'] as String,
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String?,
    );

Map<String, dynamic> _$WorkExperienceModelToJson(
  _WorkExperienceModel instance,
) => <String, dynamic>{
  'uuid': instance.uuid,
  'role': instance.role,
  'description': instance.description,
  'company': instance.company,
  'start_date': instance.startDate,
  'end_date': instance.endDate,
};
