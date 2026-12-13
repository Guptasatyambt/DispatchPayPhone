// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_receipt_reversal_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashReceiptReversalView {

 String? get reason; DateTime? get reversedAt; String? get reversedByMembershipId; String? get reversedOn;
/// Create a copy of CashReceiptReversalView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CashReceiptReversalViewCopyWith<CashReceiptReversalView> get copyWith => _$CashReceiptReversalViewCopyWithImpl<CashReceiptReversalView>(this as CashReceiptReversalView, _$identity);

  /// Serializes this CashReceiptReversalView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CashReceiptReversalView&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reversedAt, reversedAt) || other.reversedAt == reversedAt)&&(identical(other.reversedByMembershipId, reversedByMembershipId) || other.reversedByMembershipId == reversedByMembershipId)&&(identical(other.reversedOn, reversedOn) || other.reversedOn == reversedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason,reversedAt,reversedByMembershipId,reversedOn);

@override
String toString() {
  return 'CashReceiptReversalView(reason: $reason, reversedAt: $reversedAt, reversedByMembershipId: $reversedByMembershipId, reversedOn: $reversedOn)';
}


}

/// @nodoc
abstract mixin class $CashReceiptReversalViewCopyWith<$Res>  {
  factory $CashReceiptReversalViewCopyWith(CashReceiptReversalView value, $Res Function(CashReceiptReversalView) _then) = _$CashReceiptReversalViewCopyWithImpl;
@useResult
$Res call({
 String? reason, DateTime? reversedAt, String? reversedByMembershipId, String? reversedOn
});




}
/// @nodoc
class _$CashReceiptReversalViewCopyWithImpl<$Res>
    implements $CashReceiptReversalViewCopyWith<$Res> {
  _$CashReceiptReversalViewCopyWithImpl(this._self, this._then);

  final CashReceiptReversalView _self;
  final $Res Function(CashReceiptReversalView) _then;

/// Create a copy of CashReceiptReversalView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = freezed,Object? reversedAt = freezed,Object? reversedByMembershipId = freezed,Object? reversedOn = freezed,}) {
  return _then(_self.copyWith(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,reversedAt: freezed == reversedAt ? _self.reversedAt : reversedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reversedByMembershipId: freezed == reversedByMembershipId ? _self.reversedByMembershipId : reversedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,reversedOn: freezed == reversedOn ? _self.reversedOn : reversedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CashReceiptReversalView].
extension CashReceiptReversalViewPatterns on CashReceiptReversalView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CashReceiptReversalView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CashReceiptReversalView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CashReceiptReversalView value)  $default,){
final _that = this;
switch (_that) {
case _CashReceiptReversalView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CashReceiptReversalView value)?  $default,){
final _that = this;
switch (_that) {
case _CashReceiptReversalView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? reason,  DateTime? reversedAt,  String? reversedByMembershipId,  String? reversedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CashReceiptReversalView() when $default != null:
return $default(_that.reason,_that.reversedAt,_that.reversedByMembershipId,_that.reversedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? reason,  DateTime? reversedAt,  String? reversedByMembershipId,  String? reversedOn)  $default,) {final _that = this;
switch (_that) {
case _CashReceiptReversalView():
return $default(_that.reason,_that.reversedAt,_that.reversedByMembershipId,_that.reversedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? reason,  DateTime? reversedAt,  String? reversedByMembershipId,  String? reversedOn)?  $default,) {final _that = this;
switch (_that) {
case _CashReceiptReversalView() when $default != null:
return $default(_that.reason,_that.reversedAt,_that.reversedByMembershipId,_that.reversedOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CashReceiptReversalView implements CashReceiptReversalView {
  const _CashReceiptReversalView({this.reason, this.reversedAt, this.reversedByMembershipId, this.reversedOn});
  factory _CashReceiptReversalView.fromJson(Map<String, dynamic> json) => _$CashReceiptReversalViewFromJson(json);

@override final  String? reason;
@override final  DateTime? reversedAt;
@override final  String? reversedByMembershipId;
@override final  String? reversedOn;

/// Create a copy of CashReceiptReversalView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CashReceiptReversalViewCopyWith<_CashReceiptReversalView> get copyWith => __$CashReceiptReversalViewCopyWithImpl<_CashReceiptReversalView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CashReceiptReversalViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CashReceiptReversalView&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reversedAt, reversedAt) || other.reversedAt == reversedAt)&&(identical(other.reversedByMembershipId, reversedByMembershipId) || other.reversedByMembershipId == reversedByMembershipId)&&(identical(other.reversedOn, reversedOn) || other.reversedOn == reversedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason,reversedAt,reversedByMembershipId,reversedOn);

@override
String toString() {
  return 'CashReceiptReversalView(reason: $reason, reversedAt: $reversedAt, reversedByMembershipId: $reversedByMembershipId, reversedOn: $reversedOn)';
}


}

/// @nodoc
abstract mixin class _$CashReceiptReversalViewCopyWith<$Res> implements $CashReceiptReversalViewCopyWith<$Res> {
  factory _$CashReceiptReversalViewCopyWith(_CashReceiptReversalView value, $Res Function(_CashReceiptReversalView) _then) = __$CashReceiptReversalViewCopyWithImpl;
@override @useResult
$Res call({
 String? reason, DateTime? reversedAt, String? reversedByMembershipId, String? reversedOn
});




}
/// @nodoc
class __$CashReceiptReversalViewCopyWithImpl<$Res>
    implements _$CashReceiptReversalViewCopyWith<$Res> {
  __$CashReceiptReversalViewCopyWithImpl(this._self, this._then);

  final _CashReceiptReversalView _self;
  final $Res Function(_CashReceiptReversalView) _then;

/// Create a copy of CashReceiptReversalView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = freezed,Object? reversedAt = freezed,Object? reversedByMembershipId = freezed,Object? reversedOn = freezed,}) {
  return _then(_CashReceiptReversalView(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,reversedAt: freezed == reversedAt ? _self.reversedAt : reversedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reversedByMembershipId: freezed == reversedByMembershipId ? _self.reversedByMembershipId : reversedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,reversedOn: freezed == reversedOn ? _self.reversedOn : reversedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
