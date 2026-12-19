// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'social_contact_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SocialContactModel {

 String get uuid; String get label; String get url; String? get imagePath;
/// Create a copy of SocialContactModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SocialContactModelCopyWith<SocialContactModel> get copyWith => _$SocialContactModelCopyWithImpl<SocialContactModel>(this as SocialContactModel, _$identity);

  /// Serializes this SocialContactModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SocialContactModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SocialContactModel&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.imagePath, _this.imagePath) || other.imagePath == _this.imagePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SocialContactModel;
  return Object.hash(runtimeType,_this.uuid,_this.label,_this.url,_this.imagePath);
}

@override
String toString() {
  final _this = this as SocialContactModel;
  return 'SocialContactModel(uuid: ${_this.uuid}, label: ${_this.label}, url: ${_this.url}, imagePath: ${_this.imagePath})';
}


}

/// @nodoc
abstract mixin class $SocialContactModelCopyWith<$Res>  {
  factory $SocialContactModelCopyWith(SocialContactModel value, $Res Function(SocialContactModel) _then) = _$SocialContactModelCopyWithImpl;
@useResult
$Res call({
 String uuid, String label, String url, String? imagePath
});




}
/// @nodoc
class _$SocialContactModelCopyWithImpl<$Res>
    implements $SocialContactModelCopyWith<$Res> {
  _$SocialContactModelCopyWithImpl(this._self, this._then);

  final SocialContactModel _self;
  final $Res Function(SocialContactModel) _then;

/// Create a copy of SocialContactModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = null,Object? label = null,Object? url = null,Object? imagePath = freezed,}) {
  return _then(SocialContactModel(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SocialContactModel].
extension SocialContactModelPatterns on SocialContactModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SocialContactModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SocialContactModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SocialContactModel value)  $default,){
final _that = this;
switch (_that) {
case _SocialContactModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SocialContactModel value)?  $default,){
final _that = this;
switch (_that) {
case _SocialContactModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uuid,  String label,  String url,  String? imagePath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SocialContactModel() when $default != null:
return $default(_that.uuid,_that.label,_that.url,_that.imagePath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uuid,  String label,  String url,  String? imagePath)  $default,) {final _that = this;
switch (_that) {
case _SocialContactModel():
return $default(_that.uuid,_that.label,_that.url,_that.imagePath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uuid,  String label,  String url,  String? imagePath)?  $default,) {final _that = this;
switch (_that) {
case _SocialContactModel() when $default != null:
return $default(_that.uuid,_that.label,_that.url,_that.imagePath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SocialContactModel extends SocialContactModel {
  const _SocialContactModel({required this.uuid, required this.label, required this.url, this.imagePath}): super._();
  factory _SocialContactModel.fromJson(Map<String, dynamic> json) => _$SocialContactModelFromJson(json);

@override final  String uuid;
@override final  String label;
@override final  String url;
@override final  String? imagePath;

/// Create a copy of SocialContactModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SocialContactModelCopyWith<_SocialContactModel> get copyWith => __$SocialContactModelCopyWithImpl<_SocialContactModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SocialContactModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SocialContactModel&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.label, label) || other.label == label)&&(identical(other.url, url) || other.url == url)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,label,url,imagePath);
}

@override
String toString() {
    return 'SocialContactModel(uuid: $uuid, label: $label, url: $url, imagePath: $imagePath)';
}


}

/// @nodoc
abstract mixin class _$SocialContactModelCopyWith<$Res> implements $SocialContactModelCopyWith<$Res> {
  factory _$SocialContactModelCopyWith(_SocialContactModel value, $Res Function(_SocialContactModel) _then) = __$SocialContactModelCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String label, String url, String? imagePath
});




}
/// @nodoc
class __$SocialContactModelCopyWithImpl<$Res>
    implements _$SocialContactModelCopyWith<$Res> {
  __$SocialContactModelCopyWithImpl(this._self, this._then);

  final _SocialContactModel _self;
  final $Res Function(_SocialContactModel) _then;

/// Create a copy of SocialContactModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? label = null,Object? url = null,Object? imagePath = freezed,}) {
  return _then(_SocialContactModel(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
