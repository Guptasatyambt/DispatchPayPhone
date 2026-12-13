// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_receipt_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashReceiptView {

 int? get allocatedAmount; List<AllocationView>? get allocations; int? get amount; String? get claimId; String? get claimNumber; DateTime? get createdAt; CashReceiptCustomerView? get customer; String? get id; String? get note; String? get number; String? get receivedByMembershipId; String? get receivedOn;/// <code>null</code> unless reversed
 CashReceiptReversalView? get reversal; CashReceiptViewStatus? get status; int? get unappliedAmount; int? get version;
/// Create a copy of CashReceiptView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CashReceiptViewCopyWith<CashReceiptView> get copyWith => _$CashReceiptViewCopyWithImpl<CashReceiptView>(this as CashReceiptView, _$identity);

  /// Serializes this CashReceiptView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CashReceiptView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&const DeepCollectionEquality().equals(other.allocations, allocations)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.claimNumber, claimNumber) || other.claimNumber == claimNumber)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.id, id) || other.id == id)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedByMembershipId, receivedByMembershipId) || other.receivedByMembershipId == receivedByMembershipId)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn)&&(identical(other.reversal, reversal) || other.reversal == reversal)&&(identical(other.status, status) || other.status == status)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedAmount,const DeepCollectionEquality().hash(allocations),amount,claimId,claimNumber,createdAt,customer,id,note,number,receivedByMembershipId,receivedOn,reversal,status,unappliedAmount,version);

@override
String toString() {
  return 'CashReceiptView(allocatedAmount: $allocatedAmount, allocations: $allocations, amount: $amount, claimId: $claimId, claimNumber: $claimNumber, createdAt: $createdAt, customer: $customer, id: $id, note: $note, number: $number, receivedByMembershipId: $receivedByMembershipId, receivedOn: $receivedOn, reversal: $reversal, status: $status, unappliedAmount: $unappliedAmount, version: $version)';
}


}

/// @nodoc
abstract mixin class $CashReceiptViewCopyWith<$Res>  {
  factory $CashReceiptViewCopyWith(CashReceiptView value, $Res Function(CashReceiptView) _then) = _$CashReceiptViewCopyWithImpl;
@useResult
$Res call({
 int? allocatedAmount, List<AllocationView>? allocations, int? amount, String? claimId, String? claimNumber, DateTime? createdAt, CashReceiptCustomerView? customer, String? id, String? note, String? number, String? receivedByMembershipId, String? receivedOn, CashReceiptReversalView? reversal, CashReceiptViewStatus? status, int? unappliedAmount, int? version
});


$CashReceiptCustomerViewCopyWith<$Res>? get customer;$CashReceiptReversalViewCopyWith<$Res>? get reversal;

}
/// @nodoc
class _$CashReceiptViewCopyWithImpl<$Res>
    implements $CashReceiptViewCopyWith<$Res> {
  _$CashReceiptViewCopyWithImpl(this._self, this._then);

  final CashReceiptView _self;
  final $Res Function(CashReceiptView) _then;

/// Create a copy of CashReceiptView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatedAmount = freezed,Object? allocations = freezed,Object? amount = freezed,Object? claimId = freezed,Object? claimNumber = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? id = freezed,Object? note = freezed,Object? number = freezed,Object? receivedByMembershipId = freezed,Object? receivedOn = freezed,Object? reversal = freezed,Object? status = freezed,Object? unappliedAmount = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,allocations: freezed == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationView>?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,claimNumber: freezed == claimNumber ? _self.claimNumber : claimNumber // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as CashReceiptCustomerView?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedByMembershipId: freezed == receivedByMembershipId ? _self.receivedByMembershipId : receivedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,reversal: freezed == reversal ? _self.reversal : reversal // ignore: cast_nullable_to_non_nullable
as CashReceiptReversalView?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CashReceiptViewStatus?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CashReceiptView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CashReceiptCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $CashReceiptCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}/// Create a copy of CashReceiptView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CashReceiptReversalViewCopyWith<$Res>? get reversal {
    if (_self.reversal == null) {
    return null;
  }

  return $CashReceiptReversalViewCopyWith<$Res>(_self.reversal!, (value) {
    return _then(_self.copyWith(reversal: value));
  });
}
}


/// Adds pattern-matching-related methods to [CashReceiptView].
extension CashReceiptViewPatterns on CashReceiptView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CashReceiptView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CashReceiptView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CashReceiptView value)  $default,){
final _that = this;
switch (_that) {
case _CashReceiptView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CashReceiptView value)?  $default,){
final _that = this;
switch (_that) {
case _CashReceiptView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? allocatedAmount,  List<AllocationView>? allocations,  int? amount,  String? claimId,  String? claimNumber,  DateTime? createdAt,  CashReceiptCustomerView? customer,  String? id,  String? note,  String? number,  String? receivedByMembershipId,  String? receivedOn,  CashReceiptReversalView? reversal,  CashReceiptViewStatus? status,  int? unappliedAmount,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CashReceiptView() when $default != null:
return $default(_that.allocatedAmount,_that.allocations,_that.amount,_that.claimId,_that.claimNumber,_that.createdAt,_that.customer,_that.id,_that.note,_that.number,_that.receivedByMembershipId,_that.receivedOn,_that.reversal,_that.status,_that.unappliedAmount,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? allocatedAmount,  List<AllocationView>? allocations,  int? amount,  String? claimId,  String? claimNumber,  DateTime? createdAt,  CashReceiptCustomerView? customer,  String? id,  String? note,  String? number,  String? receivedByMembershipId,  String? receivedOn,  CashReceiptReversalView? reversal,  CashReceiptViewStatus? status,  int? unappliedAmount,  int? version)  $default,) {final _that = this;
switch (_that) {
case _CashReceiptView():
return $default(_that.allocatedAmount,_that.allocations,_that.amount,_that.claimId,_that.claimNumber,_that.createdAt,_that.customer,_that.id,_that.note,_that.number,_that.receivedByMembershipId,_that.receivedOn,_that.reversal,_that.status,_that.unappliedAmount,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? allocatedAmount,  List<AllocationView>? allocations,  int? amount,  String? claimId,  String? claimNumber,  DateTime? createdAt,  CashReceiptCustomerView? customer,  String? id,  String? note,  String? number,  String? receivedByMembershipId,  String? receivedOn,  CashReceiptReversalView? reversal,  CashReceiptViewStatus? status,  int? unappliedAmount,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _CashReceiptView() when $default != null:
return $default(_that.allocatedAmount,_that.allocations,_that.amount,_that.claimId,_that.claimNumber,_that.createdAt,_that.customer,_that.id,_that.note,_that.number,_that.receivedByMembershipId,_that.receivedOn,_that.reversal,_that.status,_that.unappliedAmount,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CashReceiptView implements CashReceiptView {
  const _CashReceiptView({this.allocatedAmount, final  List<AllocationView>? allocations, this.amount, this.claimId, this.claimNumber, this.createdAt, this.customer, this.id, this.note, this.number, this.receivedByMembershipId, this.receivedOn, this.reversal, this.status, this.unappliedAmount, this.version}): _allocations = allocations;
  factory _CashReceiptView.fromJson(Map<String, dynamic> json) => _$CashReceiptViewFromJson(json);

@override final  int? allocatedAmount;
 final  List<AllocationView>? _allocations;
@override List<AllocationView>? get allocations {
  final value = _allocations;
  if (value == null) return null;
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? amount;
@override final  String? claimId;
@override final  String? claimNumber;
@override final  DateTime? createdAt;
@override final  CashReceiptCustomerView? customer;
@override final  String? id;
@override final  String? note;
@override final  String? number;
@override final  String? receivedByMembershipId;
@override final  String? receivedOn;
/// <code>null</code> unless reversed
@override final  CashReceiptReversalView? reversal;
@override final  CashReceiptViewStatus? status;
@override final  int? unappliedAmount;
@override final  int? version;

/// Create a copy of CashReceiptView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CashReceiptViewCopyWith<_CashReceiptView> get copyWith => __$CashReceiptViewCopyWithImpl<_CashReceiptView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CashReceiptViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CashReceiptView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&const DeepCollectionEquality().equals(other._allocations, _allocations)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.claimNumber, claimNumber) || other.claimNumber == claimNumber)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.id, id) || other.id == id)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedByMembershipId, receivedByMembershipId) || other.receivedByMembershipId == receivedByMembershipId)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn)&&(identical(other.reversal, reversal) || other.reversal == reversal)&&(identical(other.status, status) || other.status == status)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedAmount,const DeepCollectionEquality().hash(_allocations),amount,claimId,claimNumber,createdAt,customer,id,note,number,receivedByMembershipId,receivedOn,reversal,status,unappliedAmount,version);

@override
String toString() {
  return 'CashReceiptView(allocatedAmount: $allocatedAmount, allocations: $allocations, amount: $amount, claimId: $claimId, claimNumber: $claimNumber, createdAt: $createdAt, customer: $customer, id: $id, note: $note, number: $number, receivedByMembershipId: $receivedByMembershipId, receivedOn: $receivedOn, reversal: $reversal, status: $status, unappliedAmount: $unappliedAmount, version: $version)';
}


}

/// @nodoc
abstract mixin class _$CashReceiptViewCopyWith<$Res> implements $CashReceiptViewCopyWith<$Res> {
  factory _$CashReceiptViewCopyWith(_CashReceiptView value, $Res Function(_CashReceiptView) _then) = __$CashReceiptViewCopyWithImpl;
@override @useResult
$Res call({
 int? allocatedAmount, List<AllocationView>? allocations, int? amount, String? claimId, String? claimNumber, DateTime? createdAt, CashReceiptCustomerView? customer, String? id, String? note, String? number, String? receivedByMembershipId, String? receivedOn, CashReceiptReversalView? reversal, CashReceiptViewStatus? status, int? unappliedAmount, int? version
});


@override $CashReceiptCustomerViewCopyWith<$Res>? get customer;@override $CashReceiptReversalViewCopyWith<$Res>? get reversal;

}
/// @nodoc
class __$CashReceiptViewCopyWithImpl<$Res>
    implements _$CashReceiptViewCopyWith<$Res> {
  __$CashReceiptViewCopyWithImpl(this._self, this._then);

  final _CashReceiptView _self;
  final $Res Function(_CashReceiptView) _then;

/// Create a copy of CashReceiptView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatedAmount = freezed,Object? allocations = freezed,Object? amount = freezed,Object? claimId = freezed,Object? claimNumber = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? id = freezed,Object? note = freezed,Object? number = freezed,Object? receivedByMembershipId = freezed,Object? receivedOn = freezed,Object? reversal = freezed,Object? status = freezed,Object? unappliedAmount = freezed,Object? version = freezed,}) {
  return _then(_CashReceiptView(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,allocations: freezed == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationView>?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,claimNumber: freezed == claimNumber ? _self.claimNumber : claimNumber // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as CashReceiptCustomerView?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedByMembershipId: freezed == receivedByMembershipId ? _self.receivedByMembershipId : receivedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,reversal: freezed == reversal ? _self.reversal : reversal // ignore: cast_nullable_to_non_nullable
as CashReceiptReversalView?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CashReceiptViewStatus?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CashReceiptView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CashReceiptCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $CashReceiptCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}/// Create a copy of CashReceiptView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CashReceiptReversalViewCopyWith<$Res>? get reversal {
    if (_self.reversal == null) {
    return null;
  }

  return $CashReceiptReversalViewCopyWith<$Res>(_self.reversal!, (value) {
    return _then(_self.copyWith(reversal: value));
  });
}
}

// dart format on
