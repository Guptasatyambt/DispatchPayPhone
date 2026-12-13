// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_advance_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerAdvanceView {

 int? get allocatedAmount; int? get amount; DateTime? get createdAt; AllocationCustomerView? get customer; String? get date;/// the money record (<code>/v1/payments/{id</code>}) or the credit note; the id to allocate.
///                   with <code>POST /v1/customer-advances/{id</code>/allocations}.
 String? get id;/// the payment's kind; <code>null</code> for a credit note
 CustomerAdvanceViewKind? get kind; String? get number;/// the payment; <code>null</code> for a credit note
 String? get paymentId; CustomerAdvanceViewType? get type; int? get unappliedAmount;
/// Create a copy of CustomerAdvanceView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerAdvanceViewCopyWith<CustomerAdvanceView> get copyWith => _$CustomerAdvanceViewCopyWithImpl<CustomerAdvanceView>(this as CustomerAdvanceView, _$identity);

  /// Serializes this CustomerAdvanceView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerAdvanceView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.date, date) || other.date == date)&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.type, type) || other.type == type)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedAmount,amount,createdAt,customer,date,id,kind,number,paymentId,type,unappliedAmount);

@override
String toString() {
  return 'CustomerAdvanceView(allocatedAmount: $allocatedAmount, amount: $amount, createdAt: $createdAt, customer: $customer, date: $date, id: $id, kind: $kind, number: $number, paymentId: $paymentId, type: $type, unappliedAmount: $unappliedAmount)';
}


}

/// @nodoc
abstract mixin class $CustomerAdvanceViewCopyWith<$Res>  {
  factory $CustomerAdvanceViewCopyWith(CustomerAdvanceView value, $Res Function(CustomerAdvanceView) _then) = _$CustomerAdvanceViewCopyWithImpl;
@useResult
$Res call({
 int? allocatedAmount, int? amount, DateTime? createdAt, AllocationCustomerView? customer, String? date, String? id, CustomerAdvanceViewKind? kind, String? number, String? paymentId, CustomerAdvanceViewType? type, int? unappliedAmount
});


$AllocationCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class _$CustomerAdvanceViewCopyWithImpl<$Res>
    implements $CustomerAdvanceViewCopyWith<$Res> {
  _$CustomerAdvanceViewCopyWithImpl(this._self, this._then);

  final CustomerAdvanceView _self;
  final $Res Function(CustomerAdvanceView) _then;

/// Create a copy of CustomerAdvanceView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatedAmount = freezed,Object? amount = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? date = freezed,Object? id = freezed,Object? kind = freezed,Object? number = freezed,Object? paymentId = freezed,Object? type = freezed,Object? unappliedAmount = freezed,}) {
  return _then(_self.copyWith(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as AllocationCustomerView?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CustomerAdvanceViewKind?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CustomerAdvanceViewType?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CustomerAdvanceView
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


/// Adds pattern-matching-related methods to [CustomerAdvanceView].
extension CustomerAdvanceViewPatterns on CustomerAdvanceView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerAdvanceView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerAdvanceView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerAdvanceView value)  $default,){
final _that = this;
switch (_that) {
case _CustomerAdvanceView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerAdvanceView value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerAdvanceView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? allocatedAmount,  int? amount,  DateTime? createdAt,  AllocationCustomerView? customer,  String? date,  String? id,  CustomerAdvanceViewKind? kind,  String? number,  String? paymentId,  CustomerAdvanceViewType? type,  int? unappliedAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerAdvanceView() when $default != null:
return $default(_that.allocatedAmount,_that.amount,_that.createdAt,_that.customer,_that.date,_that.id,_that.kind,_that.number,_that.paymentId,_that.type,_that.unappliedAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? allocatedAmount,  int? amount,  DateTime? createdAt,  AllocationCustomerView? customer,  String? date,  String? id,  CustomerAdvanceViewKind? kind,  String? number,  String? paymentId,  CustomerAdvanceViewType? type,  int? unappliedAmount)  $default,) {final _that = this;
switch (_that) {
case _CustomerAdvanceView():
return $default(_that.allocatedAmount,_that.amount,_that.createdAt,_that.customer,_that.date,_that.id,_that.kind,_that.number,_that.paymentId,_that.type,_that.unappliedAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? allocatedAmount,  int? amount,  DateTime? createdAt,  AllocationCustomerView? customer,  String? date,  String? id,  CustomerAdvanceViewKind? kind,  String? number,  String? paymentId,  CustomerAdvanceViewType? type,  int? unappliedAmount)?  $default,) {final _that = this;
switch (_that) {
case _CustomerAdvanceView() when $default != null:
return $default(_that.allocatedAmount,_that.amount,_that.createdAt,_that.customer,_that.date,_that.id,_that.kind,_that.number,_that.paymentId,_that.type,_that.unappliedAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerAdvanceView implements CustomerAdvanceView {
  const _CustomerAdvanceView({this.allocatedAmount, this.amount, this.createdAt, this.customer, this.date, this.id, this.kind, this.number, this.paymentId, this.type, this.unappliedAmount});
  factory _CustomerAdvanceView.fromJson(Map<String, dynamic> json) => _$CustomerAdvanceViewFromJson(json);

@override final  int? allocatedAmount;
@override final  int? amount;
@override final  DateTime? createdAt;
@override final  AllocationCustomerView? customer;
@override final  String? date;
/// the money record (<code>/v1/payments/{id</code>}) or the credit note; the id to allocate.
///                   with <code>POST /v1/customer-advances/{id</code>/allocations}.
@override final  String? id;
/// the payment's kind; <code>null</code> for a credit note
@override final  CustomerAdvanceViewKind? kind;
@override final  String? number;
/// the payment; <code>null</code> for a credit note
@override final  String? paymentId;
@override final  CustomerAdvanceViewType? type;
@override final  int? unappliedAmount;

/// Create a copy of CustomerAdvanceView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerAdvanceViewCopyWith<_CustomerAdvanceView> get copyWith => __$CustomerAdvanceViewCopyWithImpl<_CustomerAdvanceView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerAdvanceViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerAdvanceView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.date, date) || other.date == date)&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.type, type) || other.type == type)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedAmount,amount,createdAt,customer,date,id,kind,number,paymentId,type,unappliedAmount);

@override
String toString() {
  return 'CustomerAdvanceView(allocatedAmount: $allocatedAmount, amount: $amount, createdAt: $createdAt, customer: $customer, date: $date, id: $id, kind: $kind, number: $number, paymentId: $paymentId, type: $type, unappliedAmount: $unappliedAmount)';
}


}

/// @nodoc
abstract mixin class _$CustomerAdvanceViewCopyWith<$Res> implements $CustomerAdvanceViewCopyWith<$Res> {
  factory _$CustomerAdvanceViewCopyWith(_CustomerAdvanceView value, $Res Function(_CustomerAdvanceView) _then) = __$CustomerAdvanceViewCopyWithImpl;
@override @useResult
$Res call({
 int? allocatedAmount, int? amount, DateTime? createdAt, AllocationCustomerView? customer, String? date, String? id, CustomerAdvanceViewKind? kind, String? number, String? paymentId, CustomerAdvanceViewType? type, int? unappliedAmount
});


@override $AllocationCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class __$CustomerAdvanceViewCopyWithImpl<$Res>
    implements _$CustomerAdvanceViewCopyWith<$Res> {
  __$CustomerAdvanceViewCopyWithImpl(this._self, this._then);

  final _CustomerAdvanceView _self;
  final $Res Function(_CustomerAdvanceView) _then;

/// Create a copy of CustomerAdvanceView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatedAmount = freezed,Object? amount = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? date = freezed,Object? id = freezed,Object? kind = freezed,Object? number = freezed,Object? paymentId = freezed,Object? type = freezed,Object? unappliedAmount = freezed,}) {
  return _then(_CustomerAdvanceView(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as AllocationCustomerView?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CustomerAdvanceViewKind?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CustomerAdvanceViewType?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CustomerAdvanceView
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
