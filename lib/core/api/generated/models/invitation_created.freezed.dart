// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invitation_created.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvitationCreated {

 String? get businessId; String? get businessName; DateTime? get createdAt; String? get email; DateTime? get expiresAt; String? get id; String? get status;
/// Create a copy of InvitationCreated
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvitationCreatedCopyWith<InvitationCreated> get copyWith => _$InvitationCreatedCopyWithImpl<InvitationCreated>(this as InvitationCreated, _$identity);

  /// Serializes this InvitationCreated to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvitationCreated&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.email, email) || other.email == email)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessId,businessName,createdAt,email,expiresAt,id,status);

@override
String toString() {
  return 'InvitationCreated(businessId: $businessId, businessName: $businessName, createdAt: $createdAt, email: $email, expiresAt: $expiresAt, id: $id, status: $status)';
}


}

/// @nodoc
abstract mixin class $InvitationCreatedCopyWith<$Res>  {
  factory $InvitationCreatedCopyWith(InvitationCreated value, $Res Function(InvitationCreated) _then) = _$InvitationCreatedCopyWithImpl;
@useResult
$Res call({
 String? businessId, String? businessName, DateTime? createdAt, String? email, DateTime? expiresAt, String? id, String? status
});




}
/// @nodoc
class _$InvitationCreatedCopyWithImpl<$Res>
    implements $InvitationCreatedCopyWith<$Res> {
  _$InvitationCreatedCopyWithImpl(this._self, this._then);

  final InvitationCreated _self;
  final $Res Function(InvitationCreated) _then;

/// Create a copy of InvitationCreated
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? businessId = freezed,Object? businessName = freezed,Object? createdAt = freezed,Object? email = freezed,Object? expiresAt = freezed,Object? id = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,businessName: freezed == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvitationCreated].
extension InvitationCreatedPatterns on InvitationCreated {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvitationCreated value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvitationCreated() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvitationCreated value)  $default,){
final _that = this;
switch (_that) {
case _InvitationCreated():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvitationCreated value)?  $default,){
final _that = this;
switch (_that) {
case _InvitationCreated() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? businessId,  String? businessName,  DateTime? createdAt,  String? email,  DateTime? expiresAt,  String? id,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvitationCreated() when $default != null:
return $default(_that.businessId,_that.businessName,_that.createdAt,_that.email,_that.expiresAt,_that.id,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? businessId,  String? businessName,  DateTime? createdAt,  String? email,  DateTime? expiresAt,  String? id,  String? status)  $default,) {final _that = this;
switch (_that) {
case _InvitationCreated():
return $default(_that.businessId,_that.businessName,_that.createdAt,_that.email,_that.expiresAt,_that.id,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? businessId,  String? businessName,  DateTime? createdAt,  String? email,  DateTime? expiresAt,  String? id,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _InvitationCreated() when $default != null:
return $default(_that.businessId,_that.businessName,_that.createdAt,_that.email,_that.expiresAt,_that.id,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvitationCreated implements InvitationCreated {
  const _InvitationCreated({this.businessId, this.businessName, this.createdAt, this.email, this.expiresAt, this.id, this.status});
  factory _InvitationCreated.fromJson(Map<String, dynamic> json) => _$InvitationCreatedFromJson(json);

@override final  String? businessId;
@override final  String? businessName;
@override final  DateTime? createdAt;
@override final  String? email;
@override final  DateTime? expiresAt;
@override final  String? id;
@override final  String? status;

/// Create a copy of InvitationCreated
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvitationCreatedCopyWith<_InvitationCreated> get copyWith => __$InvitationCreatedCopyWithImpl<_InvitationCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvitationCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvitationCreated&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.email, email) || other.email == email)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessId,businessName,createdAt,email,expiresAt,id,status);

@override
String toString() {
  return 'InvitationCreated(businessId: $businessId, businessName: $businessName, createdAt: $createdAt, email: $email, expiresAt: $expiresAt, id: $id, status: $status)';
}


}

/// @nodoc
abstract mixin class _$InvitationCreatedCopyWith<$Res> implements $InvitationCreatedCopyWith<$Res> {
  factory _$InvitationCreatedCopyWith(_InvitationCreated value, $Res Function(_InvitationCreated) _then) = __$InvitationCreatedCopyWithImpl;
@override @useResult
$Res call({
 String? businessId, String? businessName, DateTime? createdAt, String? email, DateTime? expiresAt, String? id, String? status
});




}
/// @nodoc
class __$InvitationCreatedCopyWithImpl<$Res>
    implements _$InvitationCreatedCopyWith<$Res> {
  __$InvitationCreatedCopyWithImpl(this._self, this._then);

  final _InvitationCreated _self;
  final $Res Function(_InvitationCreated) _then;

/// Create a copy of InvitationCreated
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? businessId = freezed,Object? businessName = freezed,Object? createdAt = freezed,Object? email = freezed,Object? expiresAt = freezed,Object? id = freezed,Object? status = freezed,}) {
  return _then(_InvitationCreated(
businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,businessName: freezed == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
