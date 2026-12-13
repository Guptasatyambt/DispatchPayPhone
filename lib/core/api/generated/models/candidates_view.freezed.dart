// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidates_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CandidatesView {

 bool? get allocatable; int? get allocatedAmount; int? get amount; List<CandidateView>? get candidates; MatchingCustomerView? get customer;/// the cash receipt, cheque or bank credit (<code>/v1/payments/{id</code>})
 String? get id; String? get number; String? get paymentId; String? get rulesVersion; CandidatesViewSource? get source; int? get unappliedAmount;
/// Create a copy of CandidatesView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidatesViewCopyWith<CandidatesView> get copyWith => _$CandidatesViewCopyWithImpl<CandidatesView>(this as CandidatesView, _$identity);

  /// Serializes this CandidatesView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidatesView&&(identical(other.allocatable, allocatable) || other.allocatable == allocatable)&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.amount, amount) || other.amount == amount)&&const DeepCollectionEquality().equals(other.candidates, candidates)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.rulesVersion, rulesVersion) || other.rulesVersion == rulesVersion)&&(identical(other.source, source) || other.source == source)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatable,allocatedAmount,amount,const DeepCollectionEquality().hash(candidates),customer,id,number,paymentId,rulesVersion,source,unappliedAmount);

@override
String toString() {
  return 'CandidatesView(allocatable: $allocatable, allocatedAmount: $allocatedAmount, amount: $amount, candidates: $candidates, customer: $customer, id: $id, number: $number, paymentId: $paymentId, rulesVersion: $rulesVersion, source: $source, unappliedAmount: $unappliedAmount)';
}


}

/// @nodoc
abstract mixin class $CandidatesViewCopyWith<$Res>  {
  factory $CandidatesViewCopyWith(CandidatesView value, $Res Function(CandidatesView) _then) = _$CandidatesViewCopyWithImpl;
@useResult
$Res call({
 bool? allocatable, int? allocatedAmount, int? amount, List<CandidateView>? candidates, MatchingCustomerView? customer, String? id, String? number, String? paymentId, String? rulesVersion, CandidatesViewSource? source, int? unappliedAmount
});


$MatchingCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class _$CandidatesViewCopyWithImpl<$Res>
    implements $CandidatesViewCopyWith<$Res> {
  _$CandidatesViewCopyWithImpl(this._self, this._then);

  final CandidatesView _self;
  final $Res Function(CandidatesView) _then;

/// Create a copy of CandidatesView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatable = freezed,Object? allocatedAmount = freezed,Object? amount = freezed,Object? candidates = freezed,Object? customer = freezed,Object? id = freezed,Object? number = freezed,Object? paymentId = freezed,Object? rulesVersion = freezed,Object? source = freezed,Object? unappliedAmount = freezed,}) {
  return _then(_self.copyWith(
allocatable: freezed == allocatable ? _self.allocatable : allocatable // ignore: cast_nullable_to_non_nullable
as bool?,allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,candidates: freezed == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<CandidateView>?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as MatchingCustomerView?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,rulesVersion: freezed == rulesVersion ? _self.rulesVersion : rulesVersion // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as CandidatesViewSource?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CandidatesView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MatchingCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $MatchingCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [CandidatesView].
extension CandidatesViewPatterns on CandidatesView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidatesView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidatesView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidatesView value)  $default,){
final _that = this;
switch (_that) {
case _CandidatesView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidatesView value)?  $default,){
final _that = this;
switch (_that) {
case _CandidatesView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? allocatable,  int? allocatedAmount,  int? amount,  List<CandidateView>? candidates,  MatchingCustomerView? customer,  String? id,  String? number,  String? paymentId,  String? rulesVersion,  CandidatesViewSource? source,  int? unappliedAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidatesView() when $default != null:
return $default(_that.allocatable,_that.allocatedAmount,_that.amount,_that.candidates,_that.customer,_that.id,_that.number,_that.paymentId,_that.rulesVersion,_that.source,_that.unappliedAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? allocatable,  int? allocatedAmount,  int? amount,  List<CandidateView>? candidates,  MatchingCustomerView? customer,  String? id,  String? number,  String? paymentId,  String? rulesVersion,  CandidatesViewSource? source,  int? unappliedAmount)  $default,) {final _that = this;
switch (_that) {
case _CandidatesView():
return $default(_that.allocatable,_that.allocatedAmount,_that.amount,_that.candidates,_that.customer,_that.id,_that.number,_that.paymentId,_that.rulesVersion,_that.source,_that.unappliedAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? allocatable,  int? allocatedAmount,  int? amount,  List<CandidateView>? candidates,  MatchingCustomerView? customer,  String? id,  String? number,  String? paymentId,  String? rulesVersion,  CandidatesViewSource? source,  int? unappliedAmount)?  $default,) {final _that = this;
switch (_that) {
case _CandidatesView() when $default != null:
return $default(_that.allocatable,_that.allocatedAmount,_that.amount,_that.candidates,_that.customer,_that.id,_that.number,_that.paymentId,_that.rulesVersion,_that.source,_that.unappliedAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CandidatesView implements CandidatesView {
  const _CandidatesView({this.allocatable, this.allocatedAmount, this.amount, final  List<CandidateView>? candidates, this.customer, this.id, this.number, this.paymentId, this.rulesVersion, this.source, this.unappliedAmount}): _candidates = candidates;
  factory _CandidatesView.fromJson(Map<String, dynamic> json) => _$CandidatesViewFromJson(json);

@override final  bool? allocatable;
@override final  int? allocatedAmount;
@override final  int? amount;
 final  List<CandidateView>? _candidates;
@override List<CandidateView>? get candidates {
  final value = _candidates;
  if (value == null) return null;
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  MatchingCustomerView? customer;
/// the cash receipt, cheque or bank credit (<code>/v1/payments/{id</code>})
@override final  String? id;
@override final  String? number;
@override final  String? paymentId;
@override final  String? rulesVersion;
@override final  CandidatesViewSource? source;
@override final  int? unappliedAmount;

/// Create a copy of CandidatesView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidatesViewCopyWith<_CandidatesView> get copyWith => __$CandidatesViewCopyWithImpl<_CandidatesView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CandidatesViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidatesView&&(identical(other.allocatable, allocatable) || other.allocatable == allocatable)&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.amount, amount) || other.amount == amount)&&const DeepCollectionEquality().equals(other._candidates, _candidates)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.rulesVersion, rulesVersion) || other.rulesVersion == rulesVersion)&&(identical(other.source, source) || other.source == source)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatable,allocatedAmount,amount,const DeepCollectionEquality().hash(_candidates),customer,id,number,paymentId,rulesVersion,source,unappliedAmount);

@override
String toString() {
  return 'CandidatesView(allocatable: $allocatable, allocatedAmount: $allocatedAmount, amount: $amount, candidates: $candidates, customer: $customer, id: $id, number: $number, paymentId: $paymentId, rulesVersion: $rulesVersion, source: $source, unappliedAmount: $unappliedAmount)';
}


}

/// @nodoc
abstract mixin class _$CandidatesViewCopyWith<$Res> implements $CandidatesViewCopyWith<$Res> {
  factory _$CandidatesViewCopyWith(_CandidatesView value, $Res Function(_CandidatesView) _then) = __$CandidatesViewCopyWithImpl;
@override @useResult
$Res call({
 bool? allocatable, int? allocatedAmount, int? amount, List<CandidateView>? candidates, MatchingCustomerView? customer, String? id, String? number, String? paymentId, String? rulesVersion, CandidatesViewSource? source, int? unappliedAmount
});


@override $MatchingCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class __$CandidatesViewCopyWithImpl<$Res>
    implements _$CandidatesViewCopyWith<$Res> {
  __$CandidatesViewCopyWithImpl(this._self, this._then);

  final _CandidatesView _self;
  final $Res Function(_CandidatesView) _then;

/// Create a copy of CandidatesView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatable = freezed,Object? allocatedAmount = freezed,Object? amount = freezed,Object? candidates = freezed,Object? customer = freezed,Object? id = freezed,Object? number = freezed,Object? paymentId = freezed,Object? rulesVersion = freezed,Object? source = freezed,Object? unappliedAmount = freezed,}) {
  return _then(_CandidatesView(
allocatable: freezed == allocatable ? _self.allocatable : allocatable // ignore: cast_nullable_to_non_nullable
as bool?,allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,candidates: freezed == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<CandidateView>?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as MatchingCustomerView?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,rulesVersion: freezed == rulesVersion ? _self.rulesVersion : rulesVersion // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as CandidatesViewSource?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CandidatesView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MatchingCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $MatchingCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
