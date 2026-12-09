// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_created.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BusinessCreated {

 DateTime? get createdAt; String? get id; String? get membershipId; String? get name; String? get role; String? get status; String? get timezone;
/// Create a copy of BusinessCreated
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessCreatedCopyWith<BusinessCreated> get copyWith => _$BusinessCreatedCopyWithImpl<BusinessCreated>(this as BusinessCreated, _$identity);

  /// Serializes this BusinessCreated to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessCreated&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,id,membershipId,name,role,status,timezone);

@override
String toString() {
  return 'BusinessCreated(createdAt: $createdAt, id: $id, membershipId: $membershipId, name: $name, role: $role, status: $status, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class $BusinessCreatedCopyWith<$Res>  {
  factory $BusinessCreatedCopyWith(BusinessCreated value, $Res Function(BusinessCreated) _then) = _$BusinessCreatedCopyWithImpl;
@useResult
$Res call({
 DateTime? createdAt, String? id, String? membershipId, String? name, String? role, String? status, String? timezone
});




}
/// @nodoc
class _$BusinessCreatedCopyWithImpl<$Res>
    implements $BusinessCreatedCopyWith<$Res> {
  _$BusinessCreatedCopyWithImpl(this._self, this._then);

  final BusinessCreated _self;
  final $Res Function(BusinessCreated) _then;

/// Create a copy of BusinessCreated
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createdAt = freezed,Object? id = freezed,Object? membershipId = freezed,Object? name = freezed,Object? role = freezed,Object? status = freezed,Object? timezone = freezed,}) {
  return _then(_self.copyWith(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessCreated].
extension BusinessCreatedPatterns on BusinessCreated {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessCreated value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessCreated() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessCreated value)  $default,){
final _that = this;
switch (_that) {
case _BusinessCreated():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessCreated value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessCreated() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? createdAt,  String? id,  String? membershipId,  String? name,  String? role,  String? status,  String? timezone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessCreated() when $default != null:
return $default(_that.createdAt,_that.id,_that.membershipId,_that.name,_that.role,_that.status,_that.timezone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? createdAt,  String? id,  String? membershipId,  String? name,  String? role,  String? status,  String? timezone)  $default,) {final _that = this;
switch (_that) {
case _BusinessCreated():
return $default(_that.createdAt,_that.id,_that.membershipId,_that.name,_that.role,_that.status,_that.timezone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? createdAt,  String? id,  String? membershipId,  String? name,  String? role,  String? status,  String? timezone)?  $default,) {final _that = this;
switch (_that) {
case _BusinessCreated() when $default != null:
return $default(_that.createdAt,_that.id,_that.membershipId,_that.name,_that.role,_that.status,_that.timezone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BusinessCreated implements BusinessCreated {
  const _BusinessCreated({this.createdAt, this.id, this.membershipId, this.name, this.role, this.status, this.timezone});
  factory _BusinessCreated.fromJson(Map<String, dynamic> json) => _$BusinessCreatedFromJson(json);

@override final  DateTime? createdAt;
@override final  String? id;
@override final  String? membershipId;
@override final  String? name;
@override final  String? role;
@override final  String? status;
@override final  String? timezone;

/// Create a copy of BusinessCreated
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessCreatedCopyWith<_BusinessCreated> get copyWith => __$BusinessCreatedCopyWithImpl<_BusinessCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BusinessCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessCreated&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,id,membershipId,name,role,status,timezone);

@override
String toString() {
  return 'BusinessCreated(createdAt: $createdAt, id: $id, membershipId: $membershipId, name: $name, role: $role, status: $status, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class _$BusinessCreatedCopyWith<$Res> implements $BusinessCreatedCopyWith<$Res> {
  factory _$BusinessCreatedCopyWith(_BusinessCreated value, $Res Function(_BusinessCreated) _then) = __$BusinessCreatedCopyWithImpl;
@override @useResult
$Res call({
 DateTime? createdAt, String? id, String? membershipId, String? name, String? role, String? status, String? timezone
});




}
/// @nodoc
class __$BusinessCreatedCopyWithImpl<$Res>
    implements _$BusinessCreatedCopyWith<$Res> {
  __$BusinessCreatedCopyWithImpl(this._self, this._then);

  final _BusinessCreated _self;
  final $Res Function(_BusinessCreated) _then;

/// Create a copy of BusinessCreated
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createdAt = freezed,Object? id = freezed,Object? membershipId = freezed,Object? name = freezed,Object? role = freezed,Object? status = freezed,Object? timezone = freezed,}) {
  return _then(_BusinessCreated(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
