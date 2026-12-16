// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_experience_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkExperienceModel {

 String get uuid; String get role; String get description; String get company; String get startDate; String? get endDate;
/// Create a copy of WorkExperienceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkExperienceModelCopyWith<WorkExperienceModel> get copyWith => _$WorkExperienceModelCopyWithImpl<WorkExperienceModel>(this as WorkExperienceModel, _$identity);

  /// Serializes this WorkExperienceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkExperienceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkExperienceModel&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkExperienceModel;
  return Object.hash(runtimeType,_this.uuid,_this.role,_this.description,_this.company,_this.startDate,_this.endDate);
}

@override
String toString() {
  final _this = this as WorkExperienceModel;
  return 'WorkExperienceModel(uuid: ${_this.uuid}, role: ${_this.role}, description: ${_this.description}, company: ${_this.company}, startDate: ${_this.startDate}, endDate: ${_this.endDate})';
}


}

/// @nodoc
abstract mixin class $WorkExperienceModelCopyWith<$Res>  {
  factory $WorkExperienceModelCopyWith(WorkExperienceModel value, $Res Function(WorkExperienceModel) _then) = _$WorkExperienceModelCopyWithImpl;
@useResult
$Res call({
 String uuid, String role, String description, String company, String startDate, String? endDate
});




}
/// @nodoc
class _$WorkExperienceModelCopyWithImpl<$Res>
    implements $WorkExperienceModelCopyWith<$Res> {
  _$WorkExperienceModelCopyWithImpl(this._self, this._then);

  final WorkExperienceModel _self;
  final $Res Function(WorkExperienceModel) _then;

/// Create a copy of WorkExperienceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = null,Object? role = null,Object? description = null,Object? company = null,Object? startDate = null,Object? endDate = freezed,}) {
  return _then(WorkExperienceModel(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,company: null == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkExperienceModel].
extension WorkExperienceModelPatterns on WorkExperienceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkExperienceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkExperienceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkExperienceModel value)  $default,){
final _that = this;
switch (_that) {
case _WorkExperienceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkExperienceModel value)?  $default,){
final _that = this;
switch (_that) {
case _WorkExperienceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uuid,  String role,  String description,  String company,  String startDate,  String? endDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkExperienceModel() when $default != null:
return $default(_that.uuid,_that.role,_that.description,_that.company,_that.startDate,_that.endDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uuid,  String role,  String description,  String company,  String startDate,  String? endDate)  $default,) {final _that = this;
switch (_that) {
case _WorkExperienceModel():
return $default(_that.uuid,_that.role,_that.description,_that.company,_that.startDate,_that.endDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uuid,  String role,  String description,  String company,  String startDate,  String? endDate)?  $default,) {final _that = this;
switch (_that) {
case _WorkExperienceModel() when $default != null:
return $default(_that.uuid,_that.role,_that.description,_that.company,_that.startDate,_that.endDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkExperienceModel extends WorkExperienceModel {
  const _WorkExperienceModel({required this.uuid, required this.role, required this.description, required this.company, required this.startDate, this.endDate}): super._();
  factory _WorkExperienceModel.fromJson(Map<String, dynamic> json) => _$WorkExperienceModelFromJson(json);

@override final  String uuid;
@override final  String role;
@override final  String description;
@override final  String company;
@override final  String startDate;
@override final  String? endDate;

/// Create a copy of WorkExperienceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkExperienceModelCopyWith<_WorkExperienceModel> get copyWith => __$WorkExperienceModelCopyWithImpl<_WorkExperienceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkExperienceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkExperienceModel&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.role, role) || other.role == role)&&(identical(other.description, description) || other.description == description)&&(identical(other.company, company) || other.company == company)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,role,description,company,startDate,endDate);
}

@override
String toString() {
    return 'WorkExperienceModel(uuid: $uuid, role: $role, description: $description, company: $company, startDate: $startDate, endDate: $endDate)';
}


}

/// @nodoc
abstract mixin class _$WorkExperienceModelCopyWith<$Res> implements $WorkExperienceModelCopyWith<$Res> {
  factory _$WorkExperienceModelCopyWith(_WorkExperienceModel value, $Res Function(_WorkExperienceModel) _then) = __$WorkExperienceModelCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String role, String description, String company, String startDate, String? endDate
});




}
/// @nodoc
class __$WorkExperienceModelCopyWithImpl<$Res>
    implements _$WorkExperienceModelCopyWith<$Res> {
  __$WorkExperienceModelCopyWithImpl(this._self, this._then);

  final _WorkExperienceModel _self;
  final $Res Function(_WorkExperienceModel) _then;

/// Create a copy of WorkExperienceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? role = null,Object? description = null,Object? company = null,Object? startDate = null,Object? endDate = freezed,}) {
  return _then(_WorkExperienceModel(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,company: null == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
