// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'allocation_outcome_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AllocationOutcomeView {

 int? get allocatedAmount;/// the allocations just made
 List<AllocationDetailView>? get allocations; int? get amount; AllocationCustomerView? get customer; AllocationOutcomeViewFromType? get fromType;/// the money record (<code>/v1/payments/{id</code>}) or the credit note
 String? get id; AllocationOutcomeViewKind? get kind; String? get number; String? get paymentId; int? get unappliedAmount;
/// Create a copy of AllocationOutcomeView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllocationOutcomeViewCopyWith<AllocationOutcomeView> get copyWith => _$AllocationOutcomeViewCopyWithImpl<AllocationOutcomeView>(this as AllocationOutcomeView, _$identity);

  /// Serializes this AllocationOutcomeView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllocationOutcomeView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&const DeepCollectionEquality().equals(other.allocations, allocations)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.fromType, fromType) || other.fromType == fromType)&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedAmount,const DeepCollectionEquality().hash(allocations),amount,customer,fromType,id,kind,number,paymentId,unappliedAmount);

@override
String toString() {
  return 'AllocationOutcomeView(allocatedAmount: $allocatedAmount, allocations: $allocations, amount: $amount, customer: $customer, fromType: $fromType, id: $id, kind: $kind, number: $number, paymentId: $paymentId, unappliedAmount: $unappliedAmount)';
}


}

/// @nodoc
abstract mixin class $AllocationOutcomeViewCopyWith<$Res>  {
  factory $AllocationOutcomeViewCopyWith(AllocationOutcomeView value, $Res Function(AllocationOutcomeView) _then) = _$AllocationOutcomeViewCopyWithImpl;
@useResult
$Res call({
 int? allocatedAmount, List<AllocationDetailView>? allocations, int? amount, AllocationCustomerView? customer, AllocationOutcomeViewFromType? fromType, String? id, AllocationOutcomeViewKind? kind, String? number, String? paymentId, int? unappliedAmount
});


$AllocationCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class _$AllocationOutcomeViewCopyWithImpl<$Res>
    implements $AllocationOutcomeViewCopyWith<$Res> {
  _$AllocationOutcomeViewCopyWithImpl(this._self, this._then);

  final AllocationOutcomeView _self;
  final $Res Function(AllocationOutcomeView) _then;

/// Create a copy of AllocationOutcomeView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatedAmount = freezed,Object? allocations = freezed,Object? amount = freezed,Object? customer = freezed,Object? fromType = freezed,Object? id = freezed,Object? kind = freezed,Object? number = freezed,Object? paymentId = freezed,Object? unappliedAmount = freezed,}) {
  return _then(_self.copyWith(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,allocations: freezed == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationDetailView>?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as AllocationCustomerView?,fromType: freezed == fromType ? _self.fromType : fromType // ignore: cast_nullable_to_non_nullable
as AllocationOutcomeViewFromType?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AllocationOutcomeViewKind?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of AllocationOutcomeView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AllocationCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $AllocationCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [AllocationOutcomeView].
extension AllocationOutcomeViewPatterns on AllocationOutcomeView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllocationOutcomeView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllocationOutcomeView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllocationOutcomeView value)  $default,){
final _that = this;
switch (_that) {
case _AllocationOutcomeView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllocationOutcomeView value)?  $default,){
final _that = this;
switch (_that) {
case _AllocationOutcomeView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? allocatedAmount,  List<AllocationDetailView>? allocations,  int? amount,  AllocationCustomerView? customer,  AllocationOutcomeViewFromType? fromType,  String? id,  AllocationOutcomeViewKind? kind,  String? number,  String? paymentId,  int? unappliedAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllocationOutcomeView() when $default != null:
return $default(_that.allocatedAmount,_that.allocations,_that.amount,_that.customer,_that.fromType,_that.id,_that.kind,_that.number,_that.paymentId,_that.unappliedAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? allocatedAmount,  List<AllocationDetailView>? allocations,  int? amount,  AllocationCustomerView? customer,  AllocationOutcomeViewFromType? fromType,  String? id,  AllocationOutcomeViewKind? kind,  String? number,  String? paymentId,  int? unappliedAmount)  $default,) {final _that = this;
switch (_that) {
case _AllocationOutcomeView():
return $default(_that.allocatedAmount,_that.allocations,_that.amount,_that.customer,_that.fromType,_that.id,_that.kind,_that.number,_that.paymentId,_that.unappliedAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? allocatedAmount,  List<AllocationDetailView>? allocations,  int? amount,  AllocationCustomerView? customer,  AllocationOutcomeViewFromType? fromType,  String? id,  AllocationOutcomeViewKind? kind,  String? number,  String? paymentId,  int? unappliedAmount)?  $default,) {final _that = this;
switch (_that) {
case _AllocationOutcomeView() when $default != null:
return $default(_that.allocatedAmount,_that.allocations,_that.amount,_that.customer,_that.fromType,_that.id,_that.kind,_that.number,_that.paymentId,_that.unappliedAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllocationOutcomeView implements AllocationOutcomeView {
  const _AllocationOutcomeView({this.allocatedAmount, final  List<AllocationDetailView>? allocations, this.amount, this.customer, this.fromType, this.id, this.kind, this.number, this.paymentId, this.unappliedAmount}): _allocations = allocations;
  factory _AllocationOutcomeView.fromJson(Map<String, dynamic> json) => _$AllocationOutcomeViewFromJson(json);

@override final  int? allocatedAmount;
/// the allocations just made
 final  List<AllocationDetailView>? _allocations;
/// the allocations just made
@override List<AllocationDetailView>? get allocations {
  final value = _allocations;
  if (value == null) return null;
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? amount;
@override final  AllocationCustomerView? customer;
@override final  AllocationOutcomeViewFromType? fromType;
/// the money record (<code>/v1/payments/{id</code>}) or the credit note
@override final  String? id;
@override final  AllocationOutcomeViewKind? kind;
@override final  String? number;
@override final  String? paymentId;
@override final  int? unappliedAmount;

/// Create a copy of AllocationOutcomeView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllocationOutcomeViewCopyWith<_AllocationOutcomeView> get copyWith => __$AllocationOutcomeViewCopyWithImpl<_AllocationOutcomeView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllocationOutcomeViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllocationOutcomeView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&const DeepCollectionEquality().equals(other._allocations, _allocations)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.fromType, fromType) || other.fromType == fromType)&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedAmount,const DeepCollectionEquality().hash(_allocations),amount,customer,fromType,id,kind,number,paymentId,unappliedAmount);

@override
String toString() {
  return 'AllocationOutcomeView(allocatedAmount: $allocatedAmount, allocations: $allocations, amount: $amount, customer: $customer, fromType: $fromType, id: $id, kind: $kind, number: $number, paymentId: $paymentId, unappliedAmount: $unappliedAmount)';
}


}

/// @nodoc
abstract mixin class _$AllocationOutcomeViewCopyWith<$Res> implements $AllocationOutcomeViewCopyWith<$Res> {
  factory _$AllocationOutcomeViewCopyWith(_AllocationOutcomeView value, $Res Function(_AllocationOutcomeView) _then) = __$AllocationOutcomeViewCopyWithImpl;
@override @useResult
$Res call({
 int? allocatedAmount, List<AllocationDetailView>? allocations, int? amount, AllocationCustomerView? customer, AllocationOutcomeViewFromType? fromType, String? id, AllocationOutcomeViewKind? kind, String? number, String? paymentId, int? unappliedAmount
});


@override $AllocationCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class __$AllocationOutcomeViewCopyWithImpl<$Res>
    implements _$AllocationOutcomeViewCopyWith<$Res> {
  __$AllocationOutcomeViewCopyWithImpl(this._self, this._then);

  final _AllocationOutcomeView _self;
  final $Res Function(_AllocationOutcomeView) _then;

/// Create a copy of AllocationOutcomeView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatedAmount = freezed,Object? allocations = freezed,Object? amount = freezed,Object? customer = freezed,Object? fromType = freezed,Object? id = freezed,Object? kind = freezed,Object? number = freezed,Object? paymentId = freezed,Object? unappliedAmount = freezed,}) {
  return _then(_AllocationOutcomeView(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,allocations: freezed == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationDetailView>?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as AllocationCustomerView?,fromType: freezed == fromType ? _self.fromType : fromType // ignore: cast_nullable_to_non_nullable
as AllocationOutcomeViewFromType?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AllocationOutcomeViewKind?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of AllocationOutcomeView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AllocationCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $AllocationCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
