// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invitation_accepted.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvitationAccepted {

 String? get businessId; String? get businessName; String? get membershipId; InvitationAcceptedRole? get role; String? get status;
/// Create a copy of InvitationAccepted
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvitationAcceptedCopyWith<InvitationAccepted> get copyWith => _$InvitationAcceptedCopyWithImpl<InvitationAccepted>(this as InvitationAccepted, _$identity);

  /// Serializes this InvitationAccepted to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvitationAccepted&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessId,businessName,membershipId,role,status);

@override
String toString() {
  return 'InvitationAccepted(businessId: $businessId, businessName: $businessName, membershipId: $membershipId, role: $role, status: $status)';
}


}

/// @nodoc
abstract mixin class $InvitationAcceptedCopyWith<$Res>  {
  factory $InvitationAcceptedCopyWith(InvitationAccepted value, $Res Function(InvitationAccepted) _then) = _$InvitationAcceptedCopyWithImpl;
@useResult
$Res call({
 String? businessId, String? businessName, String? membershipId, InvitationAcceptedRole? role, String? status
});




}
/// @nodoc
class _$InvitationAcceptedCopyWithImpl<$Res>
    implements $InvitationAcceptedCopyWith<$Res> {
  _$InvitationAcceptedCopyWithImpl(this._self, this._then);

  final InvitationAccepted _self;
  final $Res Function(InvitationAccepted) _then;

/// Create a copy of InvitationAccepted
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? businessId = freezed,Object? businessName = freezed,Object? membershipId = freezed,Object? role = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,businessName: freezed == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as InvitationAcceptedRole?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvitationAccepted].
extension InvitationAcceptedPatterns on InvitationAccepted {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvitationAccepted value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvitationAccepted() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvitationAccepted value)  $default,){
final _that = this;
switch (_that) {
case _InvitationAccepted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvitationAccepted value)?  $default,){
final _that = this;
switch (_that) {
case _InvitationAccepted() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? businessId,  String? businessName,  String? membershipId,  InvitationAcceptedRole? role,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvitationAccepted() when $default != null:
return $default(_that.businessId,_that.businessName,_that.membershipId,_that.role,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? businessId,  String? businessName,  String? membershipId,  InvitationAcceptedRole? role,  String? status)  $default,) {final _that = this;
switch (_that) {
case _InvitationAccepted():
return $default(_that.businessId,_that.businessName,_that.membershipId,_that.role,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? businessId,  String? businessName,  String? membershipId,  InvitationAcceptedRole? role,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _InvitationAccepted() when $default != null:
return $default(_that.businessId,_that.businessName,_that.membershipId,_that.role,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvitationAccepted implements InvitationAccepted {
  const _InvitationAccepted({this.businessId, this.businessName, this.membershipId, this.role, this.status});
  factory _InvitationAccepted.fromJson(Map<String, dynamic> json) => _$InvitationAcceptedFromJson(json);

@override final  String? businessId;
@override final  String? businessName;
@override final  String? membershipId;
@override final  InvitationAcceptedRole? role;
@override final  String? status;

/// Create a copy of InvitationAccepted
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvitationAcceptedCopyWith<_InvitationAccepted> get copyWith => __$InvitationAcceptedCopyWithImpl<_InvitationAccepted>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvitationAcceptedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvitationAccepted&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessId,businessName,membershipId,role,status);

@override
String toString() {
  return 'InvitationAccepted(businessId: $businessId, businessName: $businessName, membershipId: $membershipId, role: $role, status: $status)';
}


}

/// @nodoc
abstract mixin class _$InvitationAcceptedCopyWith<$Res> implements $InvitationAcceptedCopyWith<$Res> {
  factory _$InvitationAcceptedCopyWith(_InvitationAccepted value, $Res Function(_InvitationAccepted) _then) = __$InvitationAcceptedCopyWithImpl;
@override @useResult
$Res call({
 String? businessId, String? businessName, String? membershipId, InvitationAcceptedRole? role, String? status
});




}
/// @nodoc
class __$InvitationAcceptedCopyWithImpl<$Res>
    implements _$InvitationAcceptedCopyWith<$Res> {
  __$InvitationAcceptedCopyWithImpl(this._self, this._then);

  final _InvitationAccepted _self;
  final $Res Function(_InvitationAccepted) _then;

/// Create a copy of InvitationAccepted
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? businessId = freezed,Object? businessName = freezed,Object? membershipId = freezed,Object? role = freezed,Object? status = freezed,}) {
  return _then(_InvitationAccepted(
businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,businessName: freezed == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as InvitationAcceptedRole?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
