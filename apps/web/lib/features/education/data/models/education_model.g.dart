// GENERATED CODE - DO NOT MODIFY BY HAND

// coverage:ignore-file

part of 'education_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EducationModel _$EducationModelFromJson(Map<String, dynamic> json) =>
    _EducationModel(
      uuid: json['uuid'] as String,
      course: json['course'] as String,
      description: json['description'] as String,
      educationalInstitution: json['educational_institution'] as String,
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String?,
    );

Map<String, dynamic> _$EducationModelToJson(_EducationModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'course': instance.course,
      'description': instance.description,
      'educational_institution': instance.educationalInstitution,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
    };
