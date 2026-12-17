// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unmatched.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Unmatched {

 String? get asOf; List<UnmatchedClaimRow>? get openClaims; int? get openClaimsTotal; List<UnmatchedPaymentRow>? get unappliedPayments; int? get unappliedTotal; List<UnmatchedBankCreditRow>? get unassignedBankCredits; int? get unassignedTotal;
/// Create a copy of Unmatched
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnmatchedCopyWith<Unmatched> get copyWith => _$UnmatchedCopyWithImpl<Unmatched>(this as Unmatched, _$identity);

  /// Serializes this Unmatched to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Unmatched&&(identical(other.asOf, asOf) || other.asOf == asOf)&&const DeepCollectionEquality().equals(other.openClaims, openClaims)&&(identical(other.openClaimsTotal, openClaimsTotal) || other.openClaimsTotal == openClaimsTotal)&&const DeepCollectionEquality().equals(other.unappliedPayments, unappliedPayments)&&(identical(other.unappliedTotal, unappliedTotal) || other.unappliedTotal == unappliedTotal)&&const DeepCollectionEquality().equals(other.unassignedBankCredits, unassignedBankCredits)&&(identical(other.unassignedTotal, unassignedTotal) || other.unassignedTotal == unassignedTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,const DeepCollectionEquality().hash(openClaims),openClaimsTotal,const DeepCollectionEquality().hash(unappliedPayments),unappliedTotal,const DeepCollectionEquality().hash(unassignedBankCredits),unassignedTotal);

@override
String toString() {
  return 'Unmatched(asOf: $asOf, openClaims: $openClaims, openClaimsTotal: $openClaimsTotal, unappliedPayments: $unappliedPayments, unappliedTotal: $unappliedTotal, unassignedBankCredits: $unassignedBankCredits, unassignedTotal: $unassignedTotal)';
}


}

/// @nodoc
abstract mixin class $UnmatchedCopyWith<$Res>  {
  factory $UnmatchedCopyWith(Unmatched value, $Res Function(Unmatched) _then) = _$UnmatchedCopyWithImpl;
@useResult
$Res call({
 String? asOf, List<UnmatchedClaimRow>? openClaims, int? openClaimsTotal, List<UnmatchedPaymentRow>? unappliedPayments, int? unappliedTotal, List<UnmatchedBankCreditRow>? unassignedBankCredits, int? unassignedTotal
});




}
/// @nodoc
class _$UnmatchedCopyWithImpl<$Res>
    implements $UnmatchedCopyWith<$Res> {
  _$UnmatchedCopyWithImpl(this._self, this._then);

  final Unmatched _self;
  final $Res Function(Unmatched) _then;

/// Create a copy of Unmatched
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asOf = freezed,Object? openClaims = freezed,Object? openClaimsTotal = freezed,Object? unappliedPayments = freezed,Object? unappliedTotal = freezed,Object? unassignedBankCredits = freezed,Object? unassignedTotal = freezed,}) {
  return _then(_self.copyWith(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,openClaims: freezed == openClaims ? _self.openClaims : openClaims // ignore: cast_nullable_to_non_nullable
as List<UnmatchedClaimRow>?,openClaimsTotal: freezed == openClaimsTotal ? _self.openClaimsTotal : openClaimsTotal // ignore: cast_nullable_to_non_nullable
as int?,unappliedPayments: freezed == unappliedPayments ? _self.unappliedPayments : unappliedPayments // ignore: cast_nullable_to_non_nullable
as List<UnmatchedPaymentRow>?,unappliedTotal: freezed == unappliedTotal ? _self.unappliedTotal : unappliedTotal // ignore: cast_nullable_to_non_nullable
as int?,unassignedBankCredits: freezed == unassignedBankCredits ? _self.unassignedBankCredits : unassignedBankCredits // ignore: cast_nullable_to_non_nullable
as List<UnmatchedBankCreditRow>?,unassignedTotal: freezed == unassignedTotal ? _self.unassignedTotal : unassignedTotal // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Unmatched].
extension UnmatchedPatterns on Unmatched {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Unmatched value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Unmatched() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Unmatched value)  $default,){
final _that = this;
switch (_that) {
case _Unmatched():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Unmatched value)?  $default,){
final _that = this;
switch (_that) {
case _Unmatched() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? asOf,  List<UnmatchedClaimRow>? openClaims,  int? openClaimsTotal,  List<UnmatchedPaymentRow>? unappliedPayments,  int? unappliedTotal,  List<UnmatchedBankCreditRow>? unassignedBankCredits,  int? unassignedTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Unmatched() when $default != null:
return $default(_that.asOf,_that.openClaims,_that.openClaimsTotal,_that.unappliedPayments,_that.unappliedTotal,_that.unassignedBankCredits,_that.unassignedTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? asOf,  List<UnmatchedClaimRow>? openClaims,  int? openClaimsTotal,  List<UnmatchedPaymentRow>? unappliedPayments,  int? unappliedTotal,  List<UnmatchedBankCreditRow>? unassignedBankCredits,  int? unassignedTotal)  $default,) {final _that = this;
switch (_that) {
case _Unmatched():
return $default(_that.asOf,_that.openClaims,_that.openClaimsTotal,_that.unappliedPayments,_that.unappliedTotal,_that.unassignedBankCredits,_that.unassignedTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? asOf,  List<UnmatchedClaimRow>? openClaims,  int? openClaimsTotal,  List<UnmatchedPaymentRow>? unappliedPayments,  int? unappliedTotal,  List<UnmatchedBankCreditRow>? unassignedBankCredits,  int? unassignedTotal)?  $default,) {final _that = this;
switch (_that) {
case _Unmatched() when $default != null:
return $default(_that.asOf,_that.openClaims,_that.openClaimsTotal,_that.unappliedPayments,_that.unappliedTotal,_that.unassignedBankCredits,_that.unassignedTotal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Unmatched implements Unmatched {
  const _Unmatched({this.asOf, final  List<UnmatchedClaimRow>? openClaims, this.openClaimsTotal, final  List<UnmatchedPaymentRow>? unappliedPayments, this.unappliedTotal, final  List<UnmatchedBankCreditRow>? unassignedBankCredits, this.unassignedTotal}): _openClaims = openClaims,_unappliedPayments = unappliedPayments,_unassignedBankCredits = unassignedBankCredits;
  factory _Unmatched.fromJson(Map<String, dynamic> json) => _$UnmatchedFromJson(json);

@override final  String? asOf;
 final  List<UnmatchedClaimRow>? _openClaims;
@override List<UnmatchedClaimRow>? get openClaims {
  final value = _openClaims;
  if (value == null) return null;
  if (_openClaims is EqualUnmodifiableListView) return _openClaims;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? openClaimsTotal;
 final  List<UnmatchedPaymentRow>? _unappliedPayments;
@override List<UnmatchedPaymentRow>? get unappliedPayments {
  final value = _unappliedPayments;
  if (value == null) return null;
  if (_unappliedPayments is EqualUnmodifiableListView) return _unappliedPayments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? unappliedTotal;
 final  List<UnmatchedBankCreditRow>? _unassignedBankCredits;
@override List<UnmatchedBankCreditRow>? get unassignedBankCredits {
  final value = _unassignedBankCredits;
  if (value == null) return null;
  if (_unassignedBankCredits is EqualUnmodifiableListView) return _unassignedBankCredits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? unassignedTotal;

/// Create a copy of Unmatched
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnmatchedCopyWith<_Unmatched> get copyWith => __$UnmatchedCopyWithImpl<_Unmatched>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnmatchedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unmatched&&(identical(other.asOf, asOf) || other.asOf == asOf)&&const DeepCollectionEquality().equals(other._openClaims, _openClaims)&&(identical(other.openClaimsTotal, openClaimsTotal) || other.openClaimsTotal == openClaimsTotal)&&const DeepCollectionEquality().equals(other._unappliedPayments, _unappliedPayments)&&(identical(other.unappliedTotal, unappliedTotal) || other.unappliedTotal == unappliedTotal)&&const DeepCollectionEquality().equals(other._unassignedBankCredits, _unassignedBankCredits)&&(identical(other.unassignedTotal, unassignedTotal) || other.unassignedTotal == unassignedTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,const DeepCollectionEquality().hash(_openClaims),openClaimsTotal,const DeepCollectionEquality().hash(_unappliedPayments),unappliedTotal,const DeepCollectionEquality().hash(_unassignedBankCredits),unassignedTotal);

@override
String toString() {
  return 'Unmatched(asOf: $asOf, openClaims: $openClaims, openClaimsTotal: $openClaimsTotal, unappliedPayments: $unappliedPayments, unappliedTotal: $unappliedTotal, unassignedBankCredits: $unassignedBankCredits, unassignedTotal: $unassignedTotal)';
}


}

/// @nodoc
abstract mixin class _$UnmatchedCopyWith<$Res> implements $UnmatchedCopyWith<$Res> {
  factory _$UnmatchedCopyWith(_Unmatched value, $Res Function(_Unmatched) _then) = __$UnmatchedCopyWithImpl;
@override @useResult
$Res call({
 String? asOf, List<UnmatchedClaimRow>? openClaims, int? openClaimsTotal, List<UnmatchedPaymentRow>? unappliedPayments, int? unappliedTotal, List<UnmatchedBankCreditRow>? unassignedBankCredits, int? unassignedTotal
});




}
/// @nodoc
class __$UnmatchedCopyWithImpl<$Res>
    implements _$UnmatchedCopyWith<$Res> {
  __$UnmatchedCopyWithImpl(this._self, this._then);

  final _Unmatched _self;
  final $Res Function(_Unmatched) _then;

/// Create a copy of Unmatched
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asOf = freezed,Object? openClaims = freezed,Object? openClaimsTotal = freezed,Object? unappliedPayments = freezed,Object? unappliedTotal = freezed,Object? unassignedBankCredits = freezed,Object? unassignedTotal = freezed,}) {
  return _then(_Unmatched(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,openClaims: freezed == openClaims ? _self._openClaims : openClaims // ignore: cast_nullable_to_non_nullable
as List<UnmatchedClaimRow>?,openClaimsTotal: freezed == openClaimsTotal ? _self.openClaimsTotal : openClaimsTotal // ignore: cast_nullable_to_non_nullable
as int?,unappliedPayments: freezed == unappliedPayments ? _self._unappliedPayments : unappliedPayments // ignore: cast_nullable_to_non_nullable
as List<UnmatchedPaymentRow>?,unappliedTotal: freezed == unappliedTotal ? _self.unappliedTotal : unappliedTotal // ignore: cast_nullable_to_non_nullable
as int?,unassignedBankCredits: freezed == unassignedBankCredits ? _self._unassignedBankCredits : unassignedBankCredits // ignore: cast_nullable_to_non_nullable
as List<UnmatchedBankCreditRow>?,unassignedTotal: freezed == unassignedTotal ? _self.unassignedTotal : unassignedTotal // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
