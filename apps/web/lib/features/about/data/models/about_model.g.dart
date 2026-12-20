// GENERATED CODE - DO NOT MODIFY BY HAND

// coverage:ignore-file

part of 'about_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AboutModel _$AboutModelFromJson(Map<String, dynamic> json) => _AboutModel(
  uuid: json['uuid'] as String,
  name: json['name'] as String,
  phone: json['phone'] as String?,
  description: json['description'] as String?,
  text: json['text'] as String?,
  avatar: json['avatar'] as String?,
  profileImage: json['profile_image'] as String?,
);

Map<String, dynamic> _$AboutModelToJson(_AboutModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'name': instance.name,
      'phone': instance.phone,
      'description': instance.description,
      'text': instance.text,
      'avatar': instance.avatar,
      'profile_image': instance.profileImage,
    };
