// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_item_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentItemView {

 bool? get allocatable; int? get allocatedAmount; PaymentItemViewAllocationStatus? get allocationStatus; int? get amount; PaymentItemViewCaptureStatus? get captureStatus; String? get claimId; String? get claimNumber;/// a cheque's linked bank credit, or a linked credit's cheque: the same money
 String? get counterpartId; DateTime? get createdAt; PaymentFeedCustomerView? get customer;/// the date received (cash, cheque) or credited (bank credit) (calendar date, yyyy-MM-dd)
 String? get date; PaymentItemViewEvidenceStatus? get evidenceStatus; String? get id; String? get number;/// the payment it currently settles
 String? get paymentId; String? get recordedByMembershipId;/// the cheque number or the bank's reference
 String? get reference; PaymentItemViewSettlementStatus? get settlementStatus; PaymentItemViewSource? get source;/// the record's own status (for example a cheque's <code>PENDING</code>)
 String? get status; int? get unappliedAmount;
/// Create a copy of PaymentItemView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentItemViewCopyWith<PaymentItemView> get copyWith => _$PaymentItemViewCopyWithImpl<PaymentItemView>(this as PaymentItemView, _$identity);

  /// Serializes this PaymentItemView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentItemView&&(identical(other.allocatable, allocatable) || other.allocatable == allocatable)&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.allocationStatus, allocationStatus) || other.allocationStatus == allocationStatus)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.captureStatus, captureStatus) || other.captureStatus == captureStatus)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.claimNumber, claimNumber) || other.claimNumber == claimNumber)&&(identical(other.counterpartId, counterpartId) || other.counterpartId == counterpartId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.date, date) || other.date == date)&&(identical(other.evidenceStatus, evidenceStatus) || other.evidenceStatus == evidenceStatus)&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.recordedByMembershipId, recordedByMembershipId) || other.recordedByMembershipId == recordedByMembershipId)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.settlementStatus, settlementStatus) || other.settlementStatus == settlementStatus)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,allocatable,allocatedAmount,allocationStatus,amount,captureStatus,claimId,claimNumber,counterpartId,createdAt,customer,date,evidenceStatus,id,number,paymentId,recordedByMembershipId,reference,settlementStatus,source,status,unappliedAmount]);

@override
String toString() {
  return 'PaymentItemView(allocatable: $allocatable, allocatedAmount: $allocatedAmount, allocationStatus: $allocationStatus, amount: $amount, captureStatus: $captureStatus, claimId: $claimId, claimNumber: $claimNumber, counterpartId: $counterpartId, createdAt: $createdAt, customer: $customer, date: $date, evidenceStatus: $evidenceStatus, id: $id, number: $number, paymentId: $paymentId, recordedByMembershipId: $recordedByMembershipId, reference: $reference, settlementStatus: $settlementStatus, source: $source, status: $status, unappliedAmount: $unappliedAmount)';
}


}

/// @nodoc
abstract mixin class $PaymentItemViewCopyWith<$Res>  {
  factory $PaymentItemViewCopyWith(PaymentItemView value, $Res Function(PaymentItemView) _then) = _$PaymentItemViewCopyWithImpl;
@useResult
$Res call({
 bool? allocatable, int? allocatedAmount, PaymentItemViewAllocationStatus? allocationStatus, int? amount, PaymentItemViewCaptureStatus? captureStatus, String? claimId, String? claimNumber, String? counterpartId, DateTime? createdAt, PaymentFeedCustomerView? customer, String? date, PaymentItemViewEvidenceStatus? evidenceStatus, String? id, String? number, String? paymentId, String? recordedByMembershipId, String? reference, PaymentItemViewSettlementStatus? settlementStatus, PaymentItemViewSource? source, String? status, int? unappliedAmount
});


$PaymentFeedCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class _$PaymentItemViewCopyWithImpl<$Res>
    implements $PaymentItemViewCopyWith<$Res> {
  _$PaymentItemViewCopyWithImpl(this._self, this._then);

  final PaymentItemView _self;
  final $Res Function(PaymentItemView) _then;

/// Create a copy of PaymentItemView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatable = freezed,Object? allocatedAmount = freezed,Object? allocationStatus = freezed,Object? amount = freezed,Object? captureStatus = freezed,Object? claimId = freezed,Object? claimNumber = freezed,Object? counterpartId = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? date = freezed,Object? evidenceStatus = freezed,Object? id = freezed,Object? number = freezed,Object? paymentId = freezed,Object? recordedByMembershipId = freezed,Object? reference = freezed,Object? settlementStatus = freezed,Object? source = freezed,Object? status = freezed,Object? unappliedAmount = freezed,}) {
  return _then(_self.copyWith(
allocatable: freezed == allocatable ? _self.allocatable : allocatable // ignore: cast_nullable_to_non_nullable
as bool?,allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,allocationStatus: freezed == allocationStatus ? _self.allocationStatus : allocationStatus // ignore: cast_nullable_to_non_nullable
as PaymentItemViewAllocationStatus?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,captureStatus: freezed == captureStatus ? _self.captureStatus : captureStatus // ignore: cast_nullable_to_non_nullable
as PaymentItemViewCaptureStatus?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,claimNumber: freezed == claimNumber ? _self.claimNumber : claimNumber // ignore: cast_nullable_to_non_nullable
as String?,counterpartId: freezed == counterpartId ? _self.counterpartId : counterpartId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as PaymentFeedCustomerView?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,evidenceStatus: freezed == evidenceStatus ? _self.evidenceStatus : evidenceStatus // ignore: cast_nullable_to_non_nullable
as PaymentItemViewEvidenceStatus?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,recordedByMembershipId: freezed == recordedByMembershipId ? _self.recordedByMembershipId : recordedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,settlementStatus: freezed == settlementStatus ? _self.settlementStatus : settlementStatus // ignore: cast_nullable_to_non_nullable
as PaymentItemViewSettlementStatus?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as PaymentItemViewSource?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of PaymentItemView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentFeedCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $PaymentFeedCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [PaymentItemView].
extension PaymentItemViewPatterns on PaymentItemView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentItemView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentItemView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentItemView value)  $default,){
final _that = this;
switch (_that) {
case _PaymentItemView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentItemView value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentItemView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? allocatable,  int? allocatedAmount,  PaymentItemViewAllocationStatus? allocationStatus,  int? amount,  PaymentItemViewCaptureStatus? captureStatus,  String? claimId,  String? claimNumber,  String? counterpartId,  DateTime? createdAt,  PaymentFeedCustomerView? customer,  String? date,  PaymentItemViewEvidenceStatus? evidenceStatus,  String? id,  String? number,  String? paymentId,  String? recordedByMembershipId,  String? reference,  PaymentItemViewSettlementStatus? settlementStatus,  PaymentItemViewSource? source,  String? status,  int? unappliedAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentItemView() when $default != null:
return $default(_that.allocatable,_that.allocatedAmount,_that.allocationStatus,_that.amount,_that.captureStatus,_that.claimId,_that.claimNumber,_that.counterpartId,_that.createdAt,_that.customer,_that.date,_that.evidenceStatus,_that.id,_that.number,_that.paymentId,_that.recordedByMembershipId,_that.reference,_that.settlementStatus,_that.source,_that.status,_that.unappliedAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? allocatable,  int? allocatedAmount,  PaymentItemViewAllocationStatus? allocationStatus,  int? amount,  PaymentItemViewCaptureStatus? captureStatus,  String? claimId,  String? claimNumber,  String? counterpartId,  DateTime? createdAt,  PaymentFeedCustomerView? customer,  String? date,  PaymentItemViewEvidenceStatus? evidenceStatus,  String? id,  String? number,  String? paymentId,  String? recordedByMembershipId,  String? reference,  PaymentItemViewSettlementStatus? settlementStatus,  PaymentItemViewSource? source,  String? status,  int? unappliedAmount)  $default,) {final _that = this;
switch (_that) {
case _PaymentItemView():
return $default(_that.allocatable,_that.allocatedAmount,_that.allocationStatus,_that.amount,_that.captureStatus,_that.claimId,_that.claimNumber,_that.counterpartId,_that.createdAt,_that.customer,_that.date,_that.evidenceStatus,_that.id,_that.number,_that.paymentId,_that.recordedByMembershipId,_that.reference,_that.settlementStatus,_that.source,_that.status,_that.unappliedAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? allocatable,  int? allocatedAmount,  PaymentItemViewAllocationStatus? allocationStatus,  int? amount,  PaymentItemViewCaptureStatus? captureStatus,  String? claimId,  String? claimNumber,  String? counterpartId,  DateTime? createdAt,  PaymentFeedCustomerView? customer,  String? date,  PaymentItemViewEvidenceStatus? evidenceStatus,  String? id,  String? number,  String? paymentId,  String? recordedByMembershipId,  String? reference,  PaymentItemViewSettlementStatus? settlementStatus,  PaymentItemViewSource? source,  String? status,  int? unappliedAmount)?  $default,) {final _that = this;
switch (_that) {
case _PaymentItemView() when $default != null:
return $default(_that.allocatable,_that.allocatedAmount,_that.allocationStatus,_that.amount,_that.captureStatus,_that.claimId,_that.claimNumber,_that.counterpartId,_that.createdAt,_that.customer,_that.date,_that.evidenceStatus,_that.id,_that.number,_that.paymentId,_that.recordedByMembershipId,_that.reference,_that.settlementStatus,_that.source,_that.status,_that.unappliedAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentItemView implements PaymentItemView {
  const _PaymentItemView({this.allocatable, this.allocatedAmount, this.allocationStatus, this.amount, this.captureStatus, this.claimId, this.claimNumber, this.counterpartId, this.createdAt, this.customer, this.date, this.evidenceStatus, this.id, this.number, this.paymentId, this.recordedByMembershipId, this.reference, this.settlementStatus, this.source, this.status, this.unappliedAmount});
  factory _PaymentItemView.fromJson(Map<String, dynamic> json) => _$PaymentItemViewFromJson(json);

@override final  bool? allocatable;
@override final  int? allocatedAmount;
@override final  PaymentItemViewAllocationStatus? allocationStatus;
@override final  int? amount;
@override final  PaymentItemViewCaptureStatus? captureStatus;
@override final  String? claimId;
@override final  String? claimNumber;
/// a cheque's linked bank credit, or a linked credit's cheque: the same money
@override final  String? counterpartId;
@override final  DateTime? createdAt;
@override final  PaymentFeedCustomerView? customer;
/// the date received (cash, cheque) or credited (bank credit) (calendar date, yyyy-MM-dd)
@override final  String? date;
@override final  PaymentItemViewEvidenceStatus? evidenceStatus;
@override final  String? id;
@override final  String? number;
/// the payment it currently settles
@override final  String? paymentId;
@override final  String? recordedByMembershipId;
/// the cheque number or the bank's reference
@override final  String? reference;
@override final  PaymentItemViewSettlementStatus? settlementStatus;
@override final  PaymentItemViewSource? source;
/// the record's own status (for example a cheque's <code>PENDING</code>)
@override final  String? status;
@override final  int? unappliedAmount;

/// Create a copy of PaymentItemView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentItemViewCopyWith<_PaymentItemView> get copyWith => __$PaymentItemViewCopyWithImpl<_PaymentItemView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentItemViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentItemView&&(identical(other.allocatable, allocatable) || other.allocatable == allocatable)&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.allocationStatus, allocationStatus) || other.allocationStatus == allocationStatus)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.captureStatus, captureStatus) || other.captureStatus == captureStatus)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.claimNumber, claimNumber) || other.claimNumber == claimNumber)&&(identical(other.counterpartId, counterpartId) || other.counterpartId == counterpartId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.date, date) || other.date == date)&&(identical(other.evidenceStatus, evidenceStatus) || other.evidenceStatus == evidenceStatus)&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.recordedByMembershipId, recordedByMembershipId) || other.recordedByMembershipId == recordedByMembershipId)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.settlementStatus, settlementStatus) || other.settlementStatus == settlementStatus)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,allocatable,allocatedAmount,allocationStatus,amount,captureStatus,claimId,claimNumber,counterpartId,createdAt,customer,date,evidenceStatus,id,number,paymentId,recordedByMembershipId,reference,settlementStatus,source,status,unappliedAmount]);

@override
String toString() {
  return 'PaymentItemView(allocatable: $allocatable, allocatedAmount: $allocatedAmount, allocationStatus: $allocationStatus, amount: $amount, captureStatus: $captureStatus, claimId: $claimId, claimNumber: $claimNumber, counterpartId: $counterpartId, createdAt: $createdAt, customer: $customer, date: $date, evidenceStatus: $evidenceStatus, id: $id, number: $number, paymentId: $paymentId, recordedByMembershipId: $recordedByMembershipId, reference: $reference, settlementStatus: $settlementStatus, source: $source, status: $status, unappliedAmount: $unappliedAmount)';
}


}

/// @nodoc
abstract mixin class _$PaymentItemViewCopyWith<$Res> implements $PaymentItemViewCopyWith<$Res> {
  factory _$PaymentItemViewCopyWith(_PaymentItemView value, $Res Function(_PaymentItemView) _then) = __$PaymentItemViewCopyWithImpl;
@override @useResult
$Res call({
 bool? allocatable, int? allocatedAmount, PaymentItemViewAllocationStatus? allocationStatus, int? amount, PaymentItemViewCaptureStatus? captureStatus, String? claimId, String? claimNumber, String? counterpartId, DateTime? createdAt, PaymentFeedCustomerView? customer, String? date, PaymentItemViewEvidenceStatus? evidenceStatus, String? id, String? number, String? paymentId, String? recordedByMembershipId, String? reference, PaymentItemViewSettlementStatus? settlementStatus, PaymentItemViewSource? source, String? status, int? unappliedAmount
});


@override $PaymentFeedCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class __$PaymentItemViewCopyWithImpl<$Res>
    implements _$PaymentItemViewCopyWith<$Res> {
  __$PaymentItemViewCopyWithImpl(this._self, this._then);

  final _PaymentItemView _self;
  final $Res Function(_PaymentItemView) _then;

/// Create a copy of PaymentItemView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatable = freezed,Object? allocatedAmount = freezed,Object? allocationStatus = freezed,Object? amount = freezed,Object? captureStatus = freezed,Object? claimId = freezed,Object? claimNumber = freezed,Object? counterpartId = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? date = freezed,Object? evidenceStatus = freezed,Object? id = freezed,Object? number = freezed,Object? paymentId = freezed,Object? recordedByMembershipId = freezed,Object? reference = freezed,Object? settlementStatus = freezed,Object? source = freezed,Object? status = freezed,Object? unappliedAmount = freezed,}) {
  return _then(_PaymentItemView(
allocatable: freezed == allocatable ? _self.allocatable : allocatable // ignore: cast_nullable_to_non_nullable
as bool?,allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,allocationStatus: freezed == allocationStatus ? _self.allocationStatus : allocationStatus // ignore: cast_nullable_to_non_nullable
as PaymentItemViewAllocationStatus?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,captureStatus: freezed == captureStatus ? _self.captureStatus : captureStatus // ignore: cast_nullable_to_non_nullable
as PaymentItemViewCaptureStatus?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,claimNumber: freezed == claimNumber ? _self.claimNumber : claimNumber // ignore: cast_nullable_to_non_nullable
as String?,counterpartId: freezed == counterpartId ? _self.counterpartId : counterpartId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as PaymentFeedCustomerView?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,evidenceStatus: freezed == evidenceStatus ? _self.evidenceStatus : evidenceStatus // ignore: cast_nullable_to_non_nullable
as PaymentItemViewEvidenceStatus?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,recordedByMembershipId: freezed == recordedByMembershipId ? _self.recordedByMembershipId : recordedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,settlementStatus: freezed == settlementStatus ? _self.settlementStatus : settlementStatus // ignore: cast_nullable_to_non_nullable
as PaymentItemViewSettlementStatus?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as PaymentItemViewSource?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of PaymentItemView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentFeedCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $PaymentFeedCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
