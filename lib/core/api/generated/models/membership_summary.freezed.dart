// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'membership_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MembershipSummary {

 String? get businessId; String? get businessName; String? get membershipId; MembershipSummaryRole? get role; String? get status; String? get timezone;
/// Create a copy of MembershipSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MembershipSummaryCopyWith<MembershipSummary> get copyWith => _$MembershipSummaryCopyWithImpl<MembershipSummary>(this as MembershipSummary, _$identity);

  /// Serializes this MembershipSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MembershipSummary&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessId,businessName,membershipId,role,status,timezone);

@override
String toString() {
  return 'MembershipSummary(businessId: $businessId, businessName: $businessName, membershipId: $membershipId, role: $role, status: $status, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class $MembershipSummaryCopyWith<$Res>  {
  factory $MembershipSummaryCopyWith(MembershipSummary value, $Res Function(MembershipSummary) _then) = _$MembershipSummaryCopyWithImpl;
@useResult
$Res call({
 String? businessId, String? businessName, String? membershipId, MembershipSummaryRole? role, String? status, String? timezone
});




}
/// @nodoc
class _$MembershipSummaryCopyWithImpl<$Res>
    implements $MembershipSummaryCopyWith<$Res> {
  _$MembershipSummaryCopyWithImpl(this._self, this._then);

  final MembershipSummary _self;
  final $Res Function(MembershipSummary) _then;

/// Create a copy of MembershipSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? businessId = freezed,Object? businessName = freezed,Object? membershipId = freezed,Object? role = freezed,Object? status = freezed,Object? timezone = freezed,}) {
  return _then(_self.copyWith(
businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,businessName: freezed == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as MembershipSummaryRole?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MembershipSummary].
extension MembershipSummaryPatterns on MembershipSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MembershipSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MembershipSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MembershipSummary value)  $default,){
final _that = this;
switch (_that) {
case _MembershipSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MembershipSummary value)?  $default,){
final _that = this;
switch (_that) {
case _MembershipSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? businessId,  String? businessName,  String? membershipId,  MembershipSummaryRole? role,  String? status,  String? timezone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MembershipSummary() when $default != null:
return $default(_that.businessId,_that.businessName,_that.membershipId,_that.role,_that.status,_that.timezone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? businessId,  String? businessName,  String? membershipId,  MembershipSummaryRole? role,  String? status,  String? timezone)  $default,) {final _that = this;
switch (_that) {
case _MembershipSummary():
return $default(_that.businessId,_that.businessName,_that.membershipId,_that.role,_that.status,_that.timezone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? businessId,  String? businessName,  String? membershipId,  MembershipSummaryRole? role,  String? status,  String? timezone)?  $default,) {final _that = this;
switch (_that) {
case _MembershipSummary() when $default != null:
return $default(_that.businessId,_that.businessName,_that.membershipId,_that.role,_that.status,_that.timezone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MembershipSummary implements MembershipSummary {
  const _MembershipSummary({this.businessId, this.businessName, this.membershipId, this.role, this.status, this.timezone});
  factory _MembershipSummary.fromJson(Map<String, dynamic> json) => _$MembershipSummaryFromJson(json);

@override final  String? businessId;
@override final  String? businessName;
@override final  String? membershipId;
@override final  MembershipSummaryRole? role;
@override final  String? status;
@override final  String? timezone;

/// Create a copy of MembershipSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MembershipSummaryCopyWith<_MembershipSummary> get copyWith => __$MembershipSummaryCopyWithImpl<_MembershipSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MembershipSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MembershipSummary&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessId,businessName,membershipId,role,status,timezone);

@override
String toString() {
  return 'MembershipSummary(businessId: $businessId, businessName: $businessName, membershipId: $membershipId, role: $role, status: $status, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class _$MembershipSummaryCopyWith<$Res> implements $MembershipSummaryCopyWith<$Res> {
  factory _$MembershipSummaryCopyWith(_MembershipSummary value, $Res Function(_MembershipSummary) _then) = __$MembershipSummaryCopyWithImpl;
@override @useResult
$Res call({
 String? businessId, String? businessName, String? membershipId, MembershipSummaryRole? role, String? status, String? timezone
});




}
/// @nodoc
class __$MembershipSummaryCopyWithImpl<$Res>
    implements _$MembershipSummaryCopyWith<$Res> {
  __$MembershipSummaryCopyWithImpl(this._self, this._then);

  final _MembershipSummary _self;
  final $Res Function(_MembershipSummary) _then;

/// Create a copy of MembershipSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? businessId = freezed,Object? businessName = freezed,Object? membershipId = freezed,Object? role = freezed,Object? status = freezed,Object? timezone = freezed,}) {
  return _then(_MembershipSummary(
businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,businessName: freezed == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as MembershipSummaryRole?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
