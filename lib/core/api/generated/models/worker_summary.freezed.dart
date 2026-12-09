// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'worker_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkerSummary {

 String? get email; DateTime? get joinedAt; String? get membershipId;/// the worker's profile mobile (E.164), as they entered it; not verified
 String? get mobile; String? get status;
/// Create a copy of WorkerSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkerSummaryCopyWith<WorkerSummary> get copyWith => _$WorkerSummaryCopyWithImpl<WorkerSummary>(this as WorkerSummary, _$identity);

  /// Serializes this WorkerSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkerSummary&&(identical(other.email, email) || other.email == email)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,joinedAt,membershipId,mobile,status);

@override
String toString() {
  return 'WorkerSummary(email: $email, joinedAt: $joinedAt, membershipId: $membershipId, mobile: $mobile, status: $status)';
}


}

/// @nodoc
abstract mixin class $WorkerSummaryCopyWith<$Res>  {
  factory $WorkerSummaryCopyWith(WorkerSummary value, $Res Function(WorkerSummary) _then) = _$WorkerSummaryCopyWithImpl;
@useResult
$Res call({
 String? email, DateTime? joinedAt, String? membershipId, String? mobile, String? status
});




}
/// @nodoc
class _$WorkerSummaryCopyWithImpl<$Res>
    implements $WorkerSummaryCopyWith<$Res> {
  _$WorkerSummaryCopyWithImpl(this._self, this._then);

  final WorkerSummary _self;
  final $Res Function(WorkerSummary) _then;

/// Create a copy of WorkerSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = freezed,Object? joinedAt = freezed,Object? membershipId = freezed,Object? mobile = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkerSummary].
extension WorkerSummaryPatterns on WorkerSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkerSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkerSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkerSummary value)  $default,){
final _that = this;
switch (_that) {
case _WorkerSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkerSummary value)?  $default,){
final _that = this;
switch (_that) {
case _WorkerSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? email,  DateTime? joinedAt,  String? membershipId,  String? mobile,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkerSummary() when $default != null:
return $default(_that.email,_that.joinedAt,_that.membershipId,_that.mobile,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? email,  DateTime? joinedAt,  String? membershipId,  String? mobile,  String? status)  $default,) {final _that = this;
switch (_that) {
case _WorkerSummary():
return $default(_that.email,_that.joinedAt,_that.membershipId,_that.mobile,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? email,  DateTime? joinedAt,  String? membershipId,  String? mobile,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _WorkerSummary() when $default != null:
return $default(_that.email,_that.joinedAt,_that.membershipId,_that.mobile,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkerSummary implements WorkerSummary {
  const _WorkerSummary({this.email, this.joinedAt, this.membershipId, this.mobile, this.status});
  factory _WorkerSummary.fromJson(Map<String, dynamic> json) => _$WorkerSummaryFromJson(json);

@override final  String? email;
@override final  DateTime? joinedAt;
@override final  String? membershipId;
/// the worker's profile mobile (E.164), as they entered it; not verified
@override final  String? mobile;
@override final  String? status;

/// Create a copy of WorkerSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkerSummaryCopyWith<_WorkerSummary> get copyWith => __$WorkerSummaryCopyWithImpl<_WorkerSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkerSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkerSummary&&(identical(other.email, email) || other.email == email)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,joinedAt,membershipId,mobile,status);

@override
String toString() {
  return 'WorkerSummary(email: $email, joinedAt: $joinedAt, membershipId: $membershipId, mobile: $mobile, status: $status)';
}


}

/// @nodoc
abstract mixin class _$WorkerSummaryCopyWith<$Res> implements $WorkerSummaryCopyWith<$Res> {
  factory _$WorkerSummaryCopyWith(_WorkerSummary value, $Res Function(_WorkerSummary) _then) = __$WorkerSummaryCopyWithImpl;
@override @useResult
$Res call({
 String? email, DateTime? joinedAt, String? membershipId, String? mobile, String? status
});




}
/// @nodoc
class __$WorkerSummaryCopyWithImpl<$Res>
    implements _$WorkerSummaryCopyWith<$Res> {
  __$WorkerSummaryCopyWithImpl(this._self, this._then);

  final _WorkerSummary _self;
  final $Res Function(_WorkerSummary) _then;

/// Create a copy of WorkerSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = freezed,Object? joinedAt = freezed,Object? membershipId = freezed,Object? mobile = freezed,Object? status = freezed,}) {
  return _then(_WorkerSummary(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
