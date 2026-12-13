// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'matching_decision_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MatchingDecisionRequest {

/// when approving, like 2026-12-01; today when omitted
 String? get allocatedOn;/// paise to allocate when approving; the suggested amount when omitted
 int? get amount;/// <code>APPROVE</code> (allocates) or <code>REJECT</code>
 String? get decision; String? get invoiceId;/// required when rejecting
 String? get reason;
/// Create a copy of MatchingDecisionRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MatchingDecisionRequestCopyWith<MatchingDecisionRequest> get copyWith => _$MatchingDecisionRequestCopyWithImpl<MatchingDecisionRequest>(this as MatchingDecisionRequest, _$identity);

  /// Serializes this MatchingDecisionRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MatchingDecisionRequest&&(identical(other.allocatedOn, allocatedOn) || other.allocatedOn == allocatedOn)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.decision, decision) || other.decision == decision)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedOn,amount,decision,invoiceId,reason);

@override
String toString() {
  return 'MatchingDecisionRequest(allocatedOn: $allocatedOn, amount: $amount, decision: $decision, invoiceId: $invoiceId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $MatchingDecisionRequestCopyWith<$Res>  {
  factory $MatchingDecisionRequestCopyWith(MatchingDecisionRequest value, $Res Function(MatchingDecisionRequest) _then) = _$MatchingDecisionRequestCopyWithImpl;
@useResult
$Res call({
 String? allocatedOn, int? amount, String? decision, String? invoiceId, String? reason
});




}
/// @nodoc
class _$MatchingDecisionRequestCopyWithImpl<$Res>
    implements $MatchingDecisionRequestCopyWith<$Res> {
  _$MatchingDecisionRequestCopyWithImpl(this._self, this._then);

  final MatchingDecisionRequest _self;
  final $Res Function(MatchingDecisionRequest) _then;

/// Create a copy of MatchingDecisionRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatedOn = freezed,Object? amount = freezed,Object? decision = freezed,Object? invoiceId = freezed,Object? reason = freezed,}) {
  return _then(_self.copyWith(
allocatedOn: freezed == allocatedOn ? _self.allocatedOn : allocatedOn // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,decision: freezed == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MatchingDecisionRequest].
extension MatchingDecisionRequestPatterns on MatchingDecisionRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MatchingDecisionRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MatchingDecisionRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MatchingDecisionRequest value)  $default,){
final _that = this;
switch (_that) {
case _MatchingDecisionRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MatchingDecisionRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MatchingDecisionRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? allocatedOn,  int? amount,  String? decision,  String? invoiceId,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MatchingDecisionRequest() when $default != null:
return $default(_that.allocatedOn,_that.amount,_that.decision,_that.invoiceId,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? allocatedOn,  int? amount,  String? decision,  String? invoiceId,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _MatchingDecisionRequest():
return $default(_that.allocatedOn,_that.amount,_that.decision,_that.invoiceId,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? allocatedOn,  int? amount,  String? decision,  String? invoiceId,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _MatchingDecisionRequest() when $default != null:
return $default(_that.allocatedOn,_that.amount,_that.decision,_that.invoiceId,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MatchingDecisionRequest implements MatchingDecisionRequest {
  const _MatchingDecisionRequest({this.allocatedOn, this.amount, this.decision, this.invoiceId, this.reason});
  factory _MatchingDecisionRequest.fromJson(Map<String, dynamic> json) => _$MatchingDecisionRequestFromJson(json);

/// when approving, like 2026-12-01; today when omitted
@override final  String? allocatedOn;
/// paise to allocate when approving; the suggested amount when omitted
@override final  int? amount;
/// <code>APPROVE</code> (allocates) or <code>REJECT</code>
@override final  String? decision;
@override final  String? invoiceId;
/// required when rejecting
@override final  String? reason;

/// Create a copy of MatchingDecisionRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MatchingDecisionRequestCopyWith<_MatchingDecisionRequest> get copyWith => __$MatchingDecisionRequestCopyWithImpl<_MatchingDecisionRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MatchingDecisionRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MatchingDecisionRequest&&(identical(other.allocatedOn, allocatedOn) || other.allocatedOn == allocatedOn)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.decision, decision) || other.decision == decision)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedOn,amount,decision,invoiceId,reason);

@override
String toString() {
  return 'MatchingDecisionRequest(allocatedOn: $allocatedOn, amount: $amount, decision: $decision, invoiceId: $invoiceId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$MatchingDecisionRequestCopyWith<$Res> implements $MatchingDecisionRequestCopyWith<$Res> {
  factory _$MatchingDecisionRequestCopyWith(_MatchingDecisionRequest value, $Res Function(_MatchingDecisionRequest) _then) = __$MatchingDecisionRequestCopyWithImpl;
@override @useResult
$Res call({
 String? allocatedOn, int? amount, String? decision, String? invoiceId, String? reason
});




}
/// @nodoc
class __$MatchingDecisionRequestCopyWithImpl<$Res>
    implements _$MatchingDecisionRequestCopyWith<$Res> {
  __$MatchingDecisionRequestCopyWithImpl(this._self, this._then);

  final _MatchingDecisionRequest _self;
  final $Res Function(_MatchingDecisionRequest) _then;

/// Create a copy of MatchingDecisionRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatedOn = freezed,Object? amount = freezed,Object? decision = freezed,Object? invoiceId = freezed,Object? reason = freezed,}) {
  return _then(_MatchingDecisionRequest(
allocatedOn: freezed == allocatedOn ? _self.allocatedOn : allocatedOn // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,decision: freezed == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
