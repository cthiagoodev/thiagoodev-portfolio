// GENERATED CODE - DO NOT MODIFY BY HAND

// coverage:ignore-file

part of 'social_contact_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SocialContactModel _$SocialContactModelFromJson(Map<String, dynamic> json) =>
    _SocialContactModel(
      uuid: json['uuid'] as String,
      label: json['label'] as String,
      url: json['url'] as String,
      imagePath: json['image_path'] as String?,
    );

Map<String, dynamic> _$SocialContactModelToJson(_SocialContactModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'label': instance.label,
      'url': instance.url,
      'image_path': instance.imagePath,
    };
