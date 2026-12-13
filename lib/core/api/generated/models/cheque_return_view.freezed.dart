// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cheque_return_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChequeReturnView {

/// the reversed payment when the cheque had cleared, else <code>null</code>
 String? get paymentId; int? get presentation; String? get reason; DateTime? get returnedAt; String? get returnedByMembershipId; String? get returnedOn;
/// Create a copy of ChequeReturnView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChequeReturnViewCopyWith<ChequeReturnView> get copyWith => _$ChequeReturnViewCopyWithImpl<ChequeReturnView>(this as ChequeReturnView, _$identity);

  /// Serializes this ChequeReturnView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChequeReturnView&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.presentation, presentation) || other.presentation == presentation)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.returnedAt, returnedAt) || other.returnedAt == returnedAt)&&(identical(other.returnedByMembershipId, returnedByMembershipId) || other.returnedByMembershipId == returnedByMembershipId)&&(identical(other.returnedOn, returnedOn) || other.returnedOn == returnedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,paymentId,presentation,reason,returnedAt,returnedByMembershipId,returnedOn);

@override
String toString() {
  return 'ChequeReturnView(paymentId: $paymentId, presentation: $presentation, reason: $reason, returnedAt: $returnedAt, returnedByMembershipId: $returnedByMembershipId, returnedOn: $returnedOn)';
}


}

/// @nodoc
abstract mixin class $ChequeReturnViewCopyWith<$Res>  {
  factory $ChequeReturnViewCopyWith(ChequeReturnView value, $Res Function(ChequeReturnView) _then) = _$ChequeReturnViewCopyWithImpl;
@useResult
$Res call({
 String? paymentId, int? presentation, String? reason, DateTime? returnedAt, String? returnedByMembershipId, String? returnedOn
});




}
/// @nodoc
class _$ChequeReturnViewCopyWithImpl<$Res>
    implements $ChequeReturnViewCopyWith<$Res> {
  _$ChequeReturnViewCopyWithImpl(this._self, this._then);

  final ChequeReturnView _self;
  final $Res Function(ChequeReturnView) _then;

/// Create a copy of ChequeReturnView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paymentId = freezed,Object? presentation = freezed,Object? reason = freezed,Object? returnedAt = freezed,Object? returnedByMembershipId = freezed,Object? returnedOn = freezed,}) {
  return _then(_self.copyWith(
paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,presentation: freezed == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as int?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,returnedAt: freezed == returnedAt ? _self.returnedAt : returnedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,returnedByMembershipId: freezed == returnedByMembershipId ? _self.returnedByMembershipId : returnedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,returnedOn: freezed == returnedOn ? _self.returnedOn : returnedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChequeReturnView].
extension ChequeReturnViewPatterns on ChequeReturnView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChequeReturnView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChequeReturnView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChequeReturnView value)  $default,){
final _that = this;
switch (_that) {
case _ChequeReturnView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChequeReturnView value)?  $default,){
final _that = this;
switch (_that) {
case _ChequeReturnView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? paymentId,  int? presentation,  String? reason,  DateTime? returnedAt,  String? returnedByMembershipId,  String? returnedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChequeReturnView() when $default != null:
return $default(_that.paymentId,_that.presentation,_that.reason,_that.returnedAt,_that.returnedByMembershipId,_that.returnedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? paymentId,  int? presentation,  String? reason,  DateTime? returnedAt,  String? returnedByMembershipId,  String? returnedOn)  $default,) {final _that = this;
switch (_that) {
case _ChequeReturnView():
return $default(_that.paymentId,_that.presentation,_that.reason,_that.returnedAt,_that.returnedByMembershipId,_that.returnedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? paymentId,  int? presentation,  String? reason,  DateTime? returnedAt,  String? returnedByMembershipId,  String? returnedOn)?  $default,) {final _that = this;
switch (_that) {
case _ChequeReturnView() when $default != null:
return $default(_that.paymentId,_that.presentation,_that.reason,_that.returnedAt,_that.returnedByMembershipId,_that.returnedOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChequeReturnView implements ChequeReturnView {
  const _ChequeReturnView({this.paymentId, this.presentation, this.reason, this.returnedAt, this.returnedByMembershipId, this.returnedOn});
  factory _ChequeReturnView.fromJson(Map<String, dynamic> json) => _$ChequeReturnViewFromJson(json);

/// the reversed payment when the cheque had cleared, else <code>null</code>
@override final  String? paymentId;
@override final  int? presentation;
@override final  String? reason;
@override final  DateTime? returnedAt;
@override final  String? returnedByMembershipId;
@override final  String? returnedOn;

/// Create a copy of ChequeReturnView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChequeReturnViewCopyWith<_ChequeReturnView> get copyWith => __$ChequeReturnViewCopyWithImpl<_ChequeReturnView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChequeReturnViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChequeReturnView&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.presentation, presentation) || other.presentation == presentation)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.returnedAt, returnedAt) || other.returnedAt == returnedAt)&&(identical(other.returnedByMembershipId, returnedByMembershipId) || other.returnedByMembershipId == returnedByMembershipId)&&(identical(other.returnedOn, returnedOn) || other.returnedOn == returnedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,paymentId,presentation,reason,returnedAt,returnedByMembershipId,returnedOn);

@override
String toString() {
  return 'ChequeReturnView(paymentId: $paymentId, presentation: $presentation, reason: $reason, returnedAt: $returnedAt, returnedByMembershipId: $returnedByMembershipId, returnedOn: $returnedOn)';
}


}

/// @nodoc
abstract mixin class _$ChequeReturnViewCopyWith<$Res> implements $ChequeReturnViewCopyWith<$Res> {
  factory _$ChequeReturnViewCopyWith(_ChequeReturnView value, $Res Function(_ChequeReturnView) _then) = __$ChequeReturnViewCopyWithImpl;
@override @useResult
$Res call({
 String? paymentId, int? presentation, String? reason, DateTime? returnedAt, String? returnedByMembershipId, String? returnedOn
});




}
/// @nodoc
class __$ChequeReturnViewCopyWithImpl<$Res>
    implements _$ChequeReturnViewCopyWith<$Res> {
  __$ChequeReturnViewCopyWithImpl(this._self, this._then);

  final _ChequeReturnView _self;
  final $Res Function(_ChequeReturnView) _then;

/// Create a copy of ChequeReturnView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paymentId = freezed,Object? presentation = freezed,Object? reason = freezed,Object? returnedAt = freezed,Object? returnedByMembershipId = freezed,Object? returnedOn = freezed,}) {
  return _then(_ChequeReturnView(
paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,presentation: freezed == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as int?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,returnedAt: freezed == returnedAt ? _self.returnedAt : returnedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,returnedByMembershipId: freezed == returnedByMembershipId ? _self.returnedByMembershipId : returnedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,returnedOn: freezed == returnedOn ? _self.returnedOn : returnedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
