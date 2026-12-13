// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cheque_receipt_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChequeReceiptView {

 int? get allocatedAmount; int? get amount; String? get bankName; String? get branch; String? get chequeDate; String? get chequeNumber; String? get claimId; String? get claimNumber; List<ClearanceView>? get clearances; DateTime? get createdAt; ChequeReceiptCustomerView? get customer; String? get id; String? get note; String? get number;/// the payment of the current clearance while <code>CLEARED</code>
 String? get paymentId; bool? get postDated;/// 1, plus one per re-presentation
 int? get presentation; String? get receivedByMembershipId; String? get receivedOn; List<ChequeReturnView>? get returns;/// pending more than {@value org.myorg.dispatchpay.payment.ChequeReceiptService.ChequeReceiptView#VALIDITY_MONTHS} months after its cheque date.
///                      (a warning; it can still be cleared).
 bool? get stale; ChequeReceiptViewStatus? get status; int? get unappliedAmount; int? get version;
/// Create a copy of ChequeReceiptView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChequeReceiptViewCopyWith<ChequeReceiptView> get copyWith => _$ChequeReceiptViewCopyWithImpl<ChequeReceiptView>(this as ChequeReceiptView, _$identity);

  /// Serializes this ChequeReceiptView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChequeReceiptView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.chequeDate, chequeDate) || other.chequeDate == chequeDate)&&(identical(other.chequeNumber, chequeNumber) || other.chequeNumber == chequeNumber)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.claimNumber, claimNumber) || other.claimNumber == claimNumber)&&const DeepCollectionEquality().equals(other.clearances, clearances)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.id, id) || other.id == id)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.postDated, postDated) || other.postDated == postDated)&&(identical(other.presentation, presentation) || other.presentation == presentation)&&(identical(other.receivedByMembershipId, receivedByMembershipId) || other.receivedByMembershipId == receivedByMembershipId)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn)&&const DeepCollectionEquality().equals(other.returns, returns)&&(identical(other.stale, stale) || other.stale == stale)&&(identical(other.status, status) || other.status == status)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,allocatedAmount,amount,bankName,branch,chequeDate,chequeNumber,claimId,claimNumber,const DeepCollectionEquality().hash(clearances),createdAt,customer,id,note,number,paymentId,postDated,presentation,receivedByMembershipId,receivedOn,const DeepCollectionEquality().hash(returns),stale,status,unappliedAmount,version]);

@override
String toString() {
  return 'ChequeReceiptView(allocatedAmount: $allocatedAmount, amount: $amount, bankName: $bankName, branch: $branch, chequeDate: $chequeDate, chequeNumber: $chequeNumber, claimId: $claimId, claimNumber: $claimNumber, clearances: $clearances, createdAt: $createdAt, customer: $customer, id: $id, note: $note, number: $number, paymentId: $paymentId, postDated: $postDated, presentation: $presentation, receivedByMembershipId: $receivedByMembershipId, receivedOn: $receivedOn, returns: $returns, stale: $stale, status: $status, unappliedAmount: $unappliedAmount, version: $version)';
}


}

/// @nodoc
abstract mixin class $ChequeReceiptViewCopyWith<$Res>  {
  factory $ChequeReceiptViewCopyWith(ChequeReceiptView value, $Res Function(ChequeReceiptView) _then) = _$ChequeReceiptViewCopyWithImpl;
@useResult
$Res call({
 int? allocatedAmount, int? amount, String? bankName, String? branch, String? chequeDate, String? chequeNumber, String? claimId, String? claimNumber, List<ClearanceView>? clearances, DateTime? createdAt, ChequeReceiptCustomerView? customer, String? id, String? note, String? number, String? paymentId, bool? postDated, int? presentation, String? receivedByMembershipId, String? receivedOn, List<ChequeReturnView>? returns, bool? stale, ChequeReceiptViewStatus? status, int? unappliedAmount, int? version
});


$ChequeReceiptCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class _$ChequeReceiptViewCopyWithImpl<$Res>
    implements $ChequeReceiptViewCopyWith<$Res> {
  _$ChequeReceiptViewCopyWithImpl(this._self, this._then);

  final ChequeReceiptView _self;
  final $Res Function(ChequeReceiptView) _then;

/// Create a copy of ChequeReceiptView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatedAmount = freezed,Object? amount = freezed,Object? bankName = freezed,Object? branch = freezed,Object? chequeDate = freezed,Object? chequeNumber = freezed,Object? claimId = freezed,Object? claimNumber = freezed,Object? clearances = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? id = freezed,Object? note = freezed,Object? number = freezed,Object? paymentId = freezed,Object? postDated = freezed,Object? presentation = freezed,Object? receivedByMembershipId = freezed,Object? receivedOn = freezed,Object? returns = freezed,Object? stale = freezed,Object? status = freezed,Object? unappliedAmount = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,chequeDate: freezed == chequeDate ? _self.chequeDate : chequeDate // ignore: cast_nullable_to_non_nullable
as String?,chequeNumber: freezed == chequeNumber ? _self.chequeNumber : chequeNumber // ignore: cast_nullable_to_non_nullable
as String?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,claimNumber: freezed == claimNumber ? _self.claimNumber : claimNumber // ignore: cast_nullable_to_non_nullable
as String?,clearances: freezed == clearances ? _self.clearances : clearances // ignore: cast_nullable_to_non_nullable
as List<ClearanceView>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as ChequeReceiptCustomerView?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,postDated: freezed == postDated ? _self.postDated : postDated // ignore: cast_nullable_to_non_nullable
as bool?,presentation: freezed == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as int?,receivedByMembershipId: freezed == receivedByMembershipId ? _self.receivedByMembershipId : receivedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,returns: freezed == returns ? _self.returns : returns // ignore: cast_nullable_to_non_nullable
as List<ChequeReturnView>?,stale: freezed == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChequeReceiptViewStatus?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ChequeReceiptView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChequeReceiptCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $ChequeReceiptCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChequeReceiptView].
extension ChequeReceiptViewPatterns on ChequeReceiptView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChequeReceiptView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChequeReceiptView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChequeReceiptView value)  $default,){
final _that = this;
switch (_that) {
case _ChequeReceiptView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChequeReceiptView value)?  $default,){
final _that = this;
switch (_that) {
case _ChequeReceiptView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? allocatedAmount,  int? amount,  String? bankName,  String? branch,  String? chequeDate,  String? chequeNumber,  String? claimId,  String? claimNumber,  List<ClearanceView>? clearances,  DateTime? createdAt,  ChequeReceiptCustomerView? customer,  String? id,  String? note,  String? number,  String? paymentId,  bool? postDated,  int? presentation,  String? receivedByMembershipId,  String? receivedOn,  List<ChequeReturnView>? returns,  bool? stale,  ChequeReceiptViewStatus? status,  int? unappliedAmount,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChequeReceiptView() when $default != null:
return $default(_that.allocatedAmount,_that.amount,_that.bankName,_that.branch,_that.chequeDate,_that.chequeNumber,_that.claimId,_that.claimNumber,_that.clearances,_that.createdAt,_that.customer,_that.id,_that.note,_that.number,_that.paymentId,_that.postDated,_that.presentation,_that.receivedByMembershipId,_that.receivedOn,_that.returns,_that.stale,_that.status,_that.unappliedAmount,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? allocatedAmount,  int? amount,  String? bankName,  String? branch,  String? chequeDate,  String? chequeNumber,  String? claimId,  String? claimNumber,  List<ClearanceView>? clearances,  DateTime? createdAt,  ChequeReceiptCustomerView? customer,  String? id,  String? note,  String? number,  String? paymentId,  bool? postDated,  int? presentation,  String? receivedByMembershipId,  String? receivedOn,  List<ChequeReturnView>? returns,  bool? stale,  ChequeReceiptViewStatus? status,  int? unappliedAmount,  int? version)  $default,) {final _that = this;
switch (_that) {
case _ChequeReceiptView():
return $default(_that.allocatedAmount,_that.amount,_that.bankName,_that.branch,_that.chequeDate,_that.chequeNumber,_that.claimId,_that.claimNumber,_that.clearances,_that.createdAt,_that.customer,_that.id,_that.note,_that.number,_that.paymentId,_that.postDated,_that.presentation,_that.receivedByMembershipId,_that.receivedOn,_that.returns,_that.stale,_that.status,_that.unappliedAmount,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? allocatedAmount,  int? amount,  String? bankName,  String? branch,  String? chequeDate,  String? chequeNumber,  String? claimId,  String? claimNumber,  List<ClearanceView>? clearances,  DateTime? createdAt,  ChequeReceiptCustomerView? customer,  String? id,  String? note,  String? number,  String? paymentId,  bool? postDated,  int? presentation,  String? receivedByMembershipId,  String? receivedOn,  List<ChequeReturnView>? returns,  bool? stale,  ChequeReceiptViewStatus? status,  int? unappliedAmount,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _ChequeReceiptView() when $default != null:
return $default(_that.allocatedAmount,_that.amount,_that.bankName,_that.branch,_that.chequeDate,_that.chequeNumber,_that.claimId,_that.claimNumber,_that.clearances,_that.createdAt,_that.customer,_that.id,_that.note,_that.number,_that.paymentId,_that.postDated,_that.presentation,_that.receivedByMembershipId,_that.receivedOn,_that.returns,_that.stale,_that.status,_that.unappliedAmount,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChequeReceiptView implements ChequeReceiptView {
  const _ChequeReceiptView({this.allocatedAmount, this.amount, this.bankName, this.branch, this.chequeDate, this.chequeNumber, this.claimId, this.claimNumber, final  List<ClearanceView>? clearances, this.createdAt, this.customer, this.id, this.note, this.number, this.paymentId, this.postDated, this.presentation, this.receivedByMembershipId, this.receivedOn, final  List<ChequeReturnView>? returns, this.stale, this.status, this.unappliedAmount, this.version}): _clearances = clearances,_returns = returns;
  factory _ChequeReceiptView.fromJson(Map<String, dynamic> json) => _$ChequeReceiptViewFromJson(json);

@override final  int? allocatedAmount;
@override final  int? amount;
@override final  String? bankName;
@override final  String? branch;
@override final  String? chequeDate;
@override final  String? chequeNumber;
@override final  String? claimId;
@override final  String? claimNumber;
 final  List<ClearanceView>? _clearances;
@override List<ClearanceView>? get clearances {
  final value = _clearances;
  if (value == null) return null;
  if (_clearances is EqualUnmodifiableListView) return _clearances;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  DateTime? createdAt;
@override final  ChequeReceiptCustomerView? customer;
@override final  String? id;
@override final  String? note;
@override final  String? number;
/// the payment of the current clearance while <code>CLEARED</code>
@override final  String? paymentId;
@override final  bool? postDated;
/// 1, plus one per re-presentation
@override final  int? presentation;
@override final  String? receivedByMembershipId;
@override final  String? receivedOn;
 final  List<ChequeReturnView>? _returns;
@override List<ChequeReturnView>? get returns {
  final value = _returns;
  if (value == null) return null;
  if (_returns is EqualUnmodifiableListView) return _returns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// pending more than {@value org.myorg.dispatchpay.payment.ChequeReceiptService.ChequeReceiptView#VALIDITY_MONTHS} months after its cheque date.
///                      (a warning; it can still be cleared).
@override final  bool? stale;
@override final  ChequeReceiptViewStatus? status;
@override final  int? unappliedAmount;
@override final  int? version;

/// Create a copy of ChequeReceiptView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChequeReceiptViewCopyWith<_ChequeReceiptView> get copyWith => __$ChequeReceiptViewCopyWithImpl<_ChequeReceiptView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChequeReceiptViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChequeReceiptView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.chequeDate, chequeDate) || other.chequeDate == chequeDate)&&(identical(other.chequeNumber, chequeNumber) || other.chequeNumber == chequeNumber)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.claimNumber, claimNumber) || other.claimNumber == claimNumber)&&const DeepCollectionEquality().equals(other._clearances, _clearances)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.id, id) || other.id == id)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.postDated, postDated) || other.postDated == postDated)&&(identical(other.presentation, presentation) || other.presentation == presentation)&&(identical(other.receivedByMembershipId, receivedByMembershipId) || other.receivedByMembershipId == receivedByMembershipId)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn)&&const DeepCollectionEquality().equals(other._returns, _returns)&&(identical(other.stale, stale) || other.stale == stale)&&(identical(other.status, status) || other.status == status)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,allocatedAmount,amount,bankName,branch,chequeDate,chequeNumber,claimId,claimNumber,const DeepCollectionEquality().hash(_clearances),createdAt,customer,id,note,number,paymentId,postDated,presentation,receivedByMembershipId,receivedOn,const DeepCollectionEquality().hash(_returns),stale,status,unappliedAmount,version]);

@override
String toString() {
  return 'ChequeReceiptView(allocatedAmount: $allocatedAmount, amount: $amount, bankName: $bankName, branch: $branch, chequeDate: $chequeDate, chequeNumber: $chequeNumber, claimId: $claimId, claimNumber: $claimNumber, clearances: $clearances, createdAt: $createdAt, customer: $customer, id: $id, note: $note, number: $number, paymentId: $paymentId, postDated: $postDated, presentation: $presentation, receivedByMembershipId: $receivedByMembershipId, receivedOn: $receivedOn, returns: $returns, stale: $stale, status: $status, unappliedAmount: $unappliedAmount, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ChequeReceiptViewCopyWith<$Res> implements $ChequeReceiptViewCopyWith<$Res> {
  factory _$ChequeReceiptViewCopyWith(_ChequeReceiptView value, $Res Function(_ChequeReceiptView) _then) = __$ChequeReceiptViewCopyWithImpl;
@override @useResult
$Res call({
 int? allocatedAmount, int? amount, String? bankName, String? branch, String? chequeDate, String? chequeNumber, String? claimId, String? claimNumber, List<ClearanceView>? clearances, DateTime? createdAt, ChequeReceiptCustomerView? customer, String? id, String? note, String? number, String? paymentId, bool? postDated, int? presentation, String? receivedByMembershipId, String? receivedOn, List<ChequeReturnView>? returns, bool? stale, ChequeReceiptViewStatus? status, int? unappliedAmount, int? version
});


@override $ChequeReceiptCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class __$ChequeReceiptViewCopyWithImpl<$Res>
    implements _$ChequeReceiptViewCopyWith<$Res> {
  __$ChequeReceiptViewCopyWithImpl(this._self, this._then);

  final _ChequeReceiptView _self;
  final $Res Function(_ChequeReceiptView) _then;

/// Create a copy of ChequeReceiptView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatedAmount = freezed,Object? amount = freezed,Object? bankName = freezed,Object? branch = freezed,Object? chequeDate = freezed,Object? chequeNumber = freezed,Object? claimId = freezed,Object? claimNumber = freezed,Object? clearances = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? id = freezed,Object? note = freezed,Object? number = freezed,Object? paymentId = freezed,Object? postDated = freezed,Object? presentation = freezed,Object? receivedByMembershipId = freezed,Object? receivedOn = freezed,Object? returns = freezed,Object? stale = freezed,Object? status = freezed,Object? unappliedAmount = freezed,Object? version = freezed,}) {
  return _then(_ChequeReceiptView(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,chequeDate: freezed == chequeDate ? _self.chequeDate : chequeDate // ignore: cast_nullable_to_non_nullable
as String?,chequeNumber: freezed == chequeNumber ? _self.chequeNumber : chequeNumber // ignore: cast_nullable_to_non_nullable
as String?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,claimNumber: freezed == claimNumber ? _self.claimNumber : claimNumber // ignore: cast_nullable_to_non_nullable
as String?,clearances: freezed == clearances ? _self._clearances : clearances // ignore: cast_nullable_to_non_nullable
as List<ClearanceView>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as ChequeReceiptCustomerView?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,postDated: freezed == postDated ? _self.postDated : postDated // ignore: cast_nullable_to_non_nullable
as bool?,presentation: freezed == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as int?,receivedByMembershipId: freezed == receivedByMembershipId ? _self.receivedByMembershipId : receivedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,returns: freezed == returns ? _self._returns : returns // ignore: cast_nullable_to_non_nullable
as List<ChequeReturnView>?,stale: freezed == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChequeReceiptViewStatus?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ChequeReceiptView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChequeReceiptCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $ChequeReceiptCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
