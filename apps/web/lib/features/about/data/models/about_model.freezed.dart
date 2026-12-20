// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'about_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AboutModel {

 String get uuid; String get name; String? get phone; String? get description; String? get text; String? get avatar; String? get profileImage;
/// Create a copy of AboutModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AboutModelCopyWith<AboutModel> get copyWith => _$AboutModelCopyWithImpl<AboutModel>(this as AboutModel, _$identity);

  /// Serializes this AboutModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AboutModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AboutModel&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.avatar, _this.avatar) || other.avatar == _this.avatar)&&(identical(other.profileImage, _this.profileImage) || other.profileImage == _this.profileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AboutModel;
  return Object.hash(runtimeType,_this.uuid,_this.name,_this.phone,_this.description,_this.text,_this.avatar,_this.profileImage);
}

@override
String toString() {
  final _this = this as AboutModel;
  return 'AboutModel(uuid: ${_this.uuid}, name: ${_this.name}, phone: ${_this.phone}, description: ${_this.description}, text: ${_this.text}, avatar: ${_this.avatar}, profileImage: ${_this.profileImage})';
}


}

/// @nodoc
abstract mixin class $AboutModelCopyWith<$Res>  {
  factory $AboutModelCopyWith(AboutModel value, $Res Function(AboutModel) _then) = _$AboutModelCopyWithImpl;
@useResult
$Res call({
 String uuid, String name, String? phone, String? description, String? text, String? avatar, String? profileImage
});




}
/// @nodoc
class _$AboutModelCopyWithImpl<$Res>
    implements $AboutModelCopyWith<$Res> {
  _$AboutModelCopyWithImpl(this._self, this._then);

  final AboutModel _self;
  final $Res Function(AboutModel) _then;

/// Create a copy of AboutModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = null,Object? name = null,Object? phone = freezed,Object? description = freezed,Object? text = freezed,Object? avatar = freezed,Object? profileImage = freezed,}) {
  return _then(AboutModel(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AboutModel].
extension AboutModelPatterns on AboutModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AboutModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AboutModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AboutModel value)  $default,){
final _that = this;
switch (_that) {
case _AboutModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AboutModel value)?  $default,){
final _that = this;
switch (_that) {
case _AboutModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uuid,  String name,  String? phone,  String? description,  String? text,  String? avatar,  String? profileImage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AboutModel() when $default != null:
return $default(_that.uuid,_that.name,_that.phone,_that.description,_that.text,_that.avatar,_that.profileImage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uuid,  String name,  String? phone,  String? description,  String? text,  String? avatar,  String? profileImage)  $default,) {final _that = this;
switch (_that) {
case _AboutModel():
return $default(_that.uuid,_that.name,_that.phone,_that.description,_that.text,_that.avatar,_that.profileImage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uuid,  String name,  String? phone,  String? description,  String? text,  String? avatar,  String? profileImage)?  $default,) {final _that = this;
switch (_that) {
case _AboutModel() when $default != null:
return $default(_that.uuid,_that.name,_that.phone,_that.description,_that.text,_that.avatar,_that.profileImage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AboutModel extends AboutModel {
  const _AboutModel({required this.uuid, required this.name, this.phone, this.description, this.text, this.avatar, this.profileImage}): super._();
  factory _AboutModel.fromJson(Map<String, dynamic> json) => _$AboutModelFromJson(json);

@override final  String uuid;
@override final  String name;
@override final  String? phone;
@override final  String? description;
@override final  String? text;
@override final  String? avatar;
@override final  String? profileImage;

/// Create a copy of AboutModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AboutModelCopyWith<_AboutModel> get copyWith => __$AboutModelCopyWithImpl<_AboutModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AboutModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AboutModel&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.description, description) || other.description == description)&&(identical(other.text, text) || other.text == text)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,name,phone,description,text,avatar,profileImage);
}

@override
String toString() {
    return 'AboutModel(uuid: $uuid, name: $name, phone: $phone, description: $description, text: $text, avatar: $avatar, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class _$AboutModelCopyWith<$Res> implements $AboutModelCopyWith<$Res> {
  factory _$AboutModelCopyWith(_AboutModel value, $Res Function(_AboutModel) _then) = __$AboutModelCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String name, String? phone, String? description, String? text, String? avatar, String? profileImage
});




}
/// @nodoc
class __$AboutModelCopyWithImpl<$Res>
    implements _$AboutModelCopyWith<$Res> {
  __$AboutModelCopyWithImpl(this._self, this._then);

  final _AboutModel _self;
  final $Res Function(_AboutModel) _then;

/// Create a copy of AboutModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? name = null,Object? phone = freezed,Object? description = freezed,Object? text = freezed,Object? avatar = freezed,Object? profileImage = freezed,}) {
  return _then(_AboutModel(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
