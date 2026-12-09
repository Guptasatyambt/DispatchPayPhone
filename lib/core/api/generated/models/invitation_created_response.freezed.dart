// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invitation_created_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvitationCreatedResponse {

 String? get businessId; String? get businessName; DateTime? get createdAt; String? get email; DateTime? get expiresAt; String? get id; String? get inviteLink; String? get status;
/// Create a copy of InvitationCreatedResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvitationCreatedResponseCopyWith<InvitationCreatedResponse> get copyWith => _$InvitationCreatedResponseCopyWithImpl<InvitationCreatedResponse>(this as InvitationCreatedResponse, _$identity);

  /// Serializes this InvitationCreatedResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvitationCreatedResponse&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.email, email) || other.email == email)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.inviteLink, inviteLink) || other.inviteLink == inviteLink)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessId,businessName,createdAt,email,expiresAt,id,inviteLink,status);

@override
String toString() {
  return 'InvitationCreatedResponse(businessId: $businessId, businessName: $businessName, createdAt: $createdAt, email: $email, expiresAt: $expiresAt, id: $id, inviteLink: $inviteLink, status: $status)';
}


}

/// @nodoc
abstract mixin class $InvitationCreatedResponseCopyWith<$Res>  {
  factory $InvitationCreatedResponseCopyWith(InvitationCreatedResponse value, $Res Function(InvitationCreatedResponse) _then) = _$InvitationCreatedResponseCopyWithImpl;
@useResult
$Res call({
 String? businessId, String? businessName, DateTime? createdAt, String? email, DateTime? expiresAt, String? id, String? inviteLink, String? status
});




}
/// @nodoc
class _$InvitationCreatedResponseCopyWithImpl<$Res>
    implements $InvitationCreatedResponseCopyWith<$Res> {
  _$InvitationCreatedResponseCopyWithImpl(this._self, this._then);

  final InvitationCreatedResponse _self;
  final $Res Function(InvitationCreatedResponse) _then;

/// Create a copy of InvitationCreatedResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? businessId = freezed,Object? businessName = freezed,Object? createdAt = freezed,Object? email = freezed,Object? expiresAt = freezed,Object? id = freezed,Object? inviteLink = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,businessName: freezed == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,inviteLink: freezed == inviteLink ? _self.inviteLink : inviteLink // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvitationCreatedResponse].
extension InvitationCreatedResponsePatterns on InvitationCreatedResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvitationCreatedResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvitationCreatedResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvitationCreatedResponse value)  $default,){
final _that = this;
switch (_that) {
case _InvitationCreatedResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvitationCreatedResponse value)?  $default,){
final _that = this;
switch (_that) {
case _InvitationCreatedResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? businessId,  String? businessName,  DateTime? createdAt,  String? email,  DateTime? expiresAt,  String? id,  String? inviteLink,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvitationCreatedResponse() when $default != null:
return $default(_that.businessId,_that.businessName,_that.createdAt,_that.email,_that.expiresAt,_that.id,_that.inviteLink,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? businessId,  String? businessName,  DateTime? createdAt,  String? email,  DateTime? expiresAt,  String? id,  String? inviteLink,  String? status)  $default,) {final _that = this;
switch (_that) {
case _InvitationCreatedResponse():
return $default(_that.businessId,_that.businessName,_that.createdAt,_that.email,_that.expiresAt,_that.id,_that.inviteLink,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? businessId,  String? businessName,  DateTime? createdAt,  String? email,  DateTime? expiresAt,  String? id,  String? inviteLink,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _InvitationCreatedResponse() when $default != null:
return $default(_that.businessId,_that.businessName,_that.createdAt,_that.email,_that.expiresAt,_that.id,_that.inviteLink,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvitationCreatedResponse implements InvitationCreatedResponse {
  const _InvitationCreatedResponse({this.businessId, this.businessName, this.createdAt, this.email, this.expiresAt, this.id, this.inviteLink, this.status});
  factory _InvitationCreatedResponse.fromJson(Map<String, dynamic> json) => _$InvitationCreatedResponseFromJson(json);

@override final  String? businessId;
@override final  String? businessName;
@override final  DateTime? createdAt;
@override final  String? email;
@override final  DateTime? expiresAt;
@override final  String? id;
@override final  String? inviteLink;
@override final  String? status;

/// Create a copy of InvitationCreatedResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvitationCreatedResponseCopyWith<_InvitationCreatedResponse> get copyWith => __$InvitationCreatedResponseCopyWithImpl<_InvitationCreatedResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvitationCreatedResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvitationCreatedResponse&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.email, email) || other.email == email)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.inviteLink, inviteLink) || other.inviteLink == inviteLink)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessId,businessName,createdAt,email,expiresAt,id,inviteLink,status);

@override
String toString() {
  return 'InvitationCreatedResponse(businessId: $businessId, businessName: $businessName, createdAt: $createdAt, email: $email, expiresAt: $expiresAt, id: $id, inviteLink: $inviteLink, status: $status)';
}


}

/// @nodoc
abstract mixin class _$InvitationCreatedResponseCopyWith<$Res> implements $InvitationCreatedResponseCopyWith<$Res> {
  factory _$InvitationCreatedResponseCopyWith(_InvitationCreatedResponse value, $Res Function(_InvitationCreatedResponse) _then) = __$InvitationCreatedResponseCopyWithImpl;
@override @useResult
$Res call({
 String? businessId, String? businessName, DateTime? createdAt, String? email, DateTime? expiresAt, String? id, String? inviteLink, String? status
});




}
/// @nodoc
class __$InvitationCreatedResponseCopyWithImpl<$Res>
    implements _$InvitationCreatedResponseCopyWith<$Res> {
  __$InvitationCreatedResponseCopyWithImpl(this._self, this._then);

  final _InvitationCreatedResponse _self;
  final $Res Function(_InvitationCreatedResponse) _then;

/// Create a copy of InvitationCreatedResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? businessId = freezed,Object? businessName = freezed,Object? createdAt = freezed,Object? email = freezed,Object? expiresAt = freezed,Object? id = freezed,Object? inviteLink = freezed,Object? status = freezed,}) {
  return _then(_InvitationCreatedResponse(
businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,businessName: freezed == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,inviteLink: freezed == inviteLink ? _self.inviteLink : inviteLink // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
