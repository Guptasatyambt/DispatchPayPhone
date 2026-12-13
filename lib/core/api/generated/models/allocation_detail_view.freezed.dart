// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'allocation_detail_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AllocationDetailView {

 String? get allocatedOn; int? get amount; DateTime? get createdAt; String? get createdByMembershipId; AllocationCustomerView? get customer;/// the matching decision that approved it, if any
 String? get decisionId;/// the money record (<code>/v1/payments/{id</code>}) or the credit note applied
 String? get fromId; AllocationDetailViewFromType? get fromType; String? get id; String? get invoiceId; String? get invoiceNumber;/// the payment's kind; <code>null</code> for a credit note
 AllocationDetailViewKind? get kind; String? get note;/// the payment's or credit note's number
 String? get number;/// the payment applied; <code>null</code> for a credit note
 String? get paymentId;/// <code>null</code> while active
 AllocationReversalView? get reversal; AllocationDetailViewSource? get source; AllocationDetailViewStatus? get status;
/// Create a copy of AllocationDetailView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllocationDetailViewCopyWith<AllocationDetailView> get copyWith => _$AllocationDetailViewCopyWithImpl<AllocationDetailView>(this as AllocationDetailView, _$identity);

  /// Serializes this AllocationDetailView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllocationDetailView&&(identical(other.allocatedOn, allocatedOn) || other.allocatedOn == allocatedOn)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.decisionId, decisionId) || other.decisionId == decisionId)&&(identical(other.fromId, fromId) || other.fromId == fromId)&&(identical(other.fromType, fromType) || other.fromType == fromType)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.reversal, reversal) || other.reversal == reversal)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedOn,amount,createdAt,createdByMembershipId,customer,decisionId,fromId,fromType,id,invoiceId,invoiceNumber,kind,note,number,paymentId,reversal,source,status);

@override
String toString() {
  return 'AllocationDetailView(allocatedOn: $allocatedOn, amount: $amount, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, customer: $customer, decisionId: $decisionId, fromId: $fromId, fromType: $fromType, id: $id, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber, kind: $kind, note: $note, number: $number, paymentId: $paymentId, reversal: $reversal, source: $source, status: $status)';
}


}

/// @nodoc
abstract mixin class $AllocationDetailViewCopyWith<$Res>  {
  factory $AllocationDetailViewCopyWith(AllocationDetailView value, $Res Function(AllocationDetailView) _then) = _$AllocationDetailViewCopyWithImpl;
@useResult
$Res call({
 String? allocatedOn, int? amount, DateTime? createdAt, String? createdByMembershipId, AllocationCustomerView? customer, String? decisionId, String? fromId, AllocationDetailViewFromType? fromType, String? id, String? invoiceId, String? invoiceNumber, AllocationDetailViewKind? kind, String? note, String? number, String? paymentId, AllocationReversalView? reversal, AllocationDetailViewSource? source, AllocationDetailViewStatus? status
});


$AllocationCustomerViewCopyWith<$Res>? get customer;$AllocationReversalViewCopyWith<$Res>? get reversal;

}
/// @nodoc
class _$AllocationDetailViewCopyWithImpl<$Res>
    implements $AllocationDetailViewCopyWith<$Res> {
  _$AllocationDetailViewCopyWithImpl(this._self, this._then);

  final AllocationDetailView _self;
  final $Res Function(AllocationDetailView) _then;

/// Create a copy of AllocationDetailView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatedOn = freezed,Object? amount = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? customer = freezed,Object? decisionId = freezed,Object? fromId = freezed,Object? fromType = freezed,Object? id = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,Object? kind = freezed,Object? note = freezed,Object? number = freezed,Object? paymentId = freezed,Object? reversal = freezed,Object? source = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
allocatedOn: freezed == allocatedOn ? _self.allocatedOn : allocatedOn // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as AllocationCustomerView?,decisionId: freezed == decisionId ? _self.decisionId : decisionId // ignore: cast_nullable_to_non_nullable
as String?,fromId: freezed == fromId ? _self.fromId : fromId // ignore: cast_nullable_to_non_nullable
as String?,fromType: freezed == fromType ? _self.fromType : fromType // ignore: cast_nullable_to_non_nullable
as AllocationDetailViewFromType?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AllocationDetailViewKind?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,reversal: freezed == reversal ? _self.reversal : reversal // ignore: cast_nullable_to_non_nullable
as AllocationReversalView?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as AllocationDetailViewSource?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AllocationDetailViewStatus?,
  ));
}
/// Create a copy of AllocationDetailView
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
}/// Create a copy of AllocationDetailView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AllocationReversalViewCopyWith<$Res>? get reversal {
    if (_self.reversal == null) {
    return null;
  }

  return $AllocationReversalViewCopyWith<$Res>(_self.reversal!, (value) {
    return _then(_self.copyWith(reversal: value));
  });
}
}


/// Adds pattern-matching-related methods to [AllocationDetailView].
extension AllocationDetailViewPatterns on AllocationDetailView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllocationDetailView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllocationDetailView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllocationDetailView value)  $default,){
final _that = this;
switch (_that) {
case _AllocationDetailView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllocationDetailView value)?  $default,){
final _that = this;
switch (_that) {
case _AllocationDetailView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? allocatedOn,  int? amount,  DateTime? createdAt,  String? createdByMembershipId,  AllocationCustomerView? customer,  String? decisionId,  String? fromId,  AllocationDetailViewFromType? fromType,  String? id,  String? invoiceId,  String? invoiceNumber,  AllocationDetailViewKind? kind,  String? note,  String? number,  String? paymentId,  AllocationReversalView? reversal,  AllocationDetailViewSource? source,  AllocationDetailViewStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllocationDetailView() when $default != null:
return $default(_that.allocatedOn,_that.amount,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.decisionId,_that.fromId,_that.fromType,_that.id,_that.invoiceId,_that.invoiceNumber,_that.kind,_that.note,_that.number,_that.paymentId,_that.reversal,_that.source,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? allocatedOn,  int? amount,  DateTime? createdAt,  String? createdByMembershipId,  AllocationCustomerView? customer,  String? decisionId,  String? fromId,  AllocationDetailViewFromType? fromType,  String? id,  String? invoiceId,  String? invoiceNumber,  AllocationDetailViewKind? kind,  String? note,  String? number,  String? paymentId,  AllocationReversalView? reversal,  AllocationDetailViewSource? source,  AllocationDetailViewStatus? status)  $default,) {final _that = this;
switch (_that) {
case _AllocationDetailView():
return $default(_that.allocatedOn,_that.amount,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.decisionId,_that.fromId,_that.fromType,_that.id,_that.invoiceId,_that.invoiceNumber,_that.kind,_that.note,_that.number,_that.paymentId,_that.reversal,_that.source,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? allocatedOn,  int? amount,  DateTime? createdAt,  String? createdByMembershipId,  AllocationCustomerView? customer,  String? decisionId,  String? fromId,  AllocationDetailViewFromType? fromType,  String? id,  String? invoiceId,  String? invoiceNumber,  AllocationDetailViewKind? kind,  String? note,  String? number,  String? paymentId,  AllocationReversalView? reversal,  AllocationDetailViewSource? source,  AllocationDetailViewStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _AllocationDetailView() when $default != null:
return $default(_that.allocatedOn,_that.amount,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.decisionId,_that.fromId,_that.fromType,_that.id,_that.invoiceId,_that.invoiceNumber,_that.kind,_that.note,_that.number,_that.paymentId,_that.reversal,_that.source,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllocationDetailView implements AllocationDetailView {
  const _AllocationDetailView({this.allocatedOn, this.amount, this.createdAt, this.createdByMembershipId, this.customer, this.decisionId, this.fromId, this.fromType, this.id, this.invoiceId, this.invoiceNumber, this.kind, this.note, this.number, this.paymentId, this.reversal, this.source, this.status});
  factory _AllocationDetailView.fromJson(Map<String, dynamic> json) => _$AllocationDetailViewFromJson(json);

@override final  String? allocatedOn;
@override final  int? amount;
@override final  DateTime? createdAt;
@override final  String? createdByMembershipId;
@override final  AllocationCustomerView? customer;
/// the matching decision that approved it, if any
@override final  String? decisionId;
/// the money record (<code>/v1/payments/{id</code>}) or the credit note applied
@override final  String? fromId;
@override final  AllocationDetailViewFromType? fromType;
@override final  String? id;
@override final  String? invoiceId;
@override final  String? invoiceNumber;
/// the payment's kind; <code>null</code> for a credit note
@override final  AllocationDetailViewKind? kind;
@override final  String? note;
/// the payment's or credit note's number
@override final  String? number;
/// the payment applied; <code>null</code> for a credit note
@override final  String? paymentId;
/// <code>null</code> while active
@override final  AllocationReversalView? reversal;
@override final  AllocationDetailViewSource? source;
@override final  AllocationDetailViewStatus? status;

/// Create a copy of AllocationDetailView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllocationDetailViewCopyWith<_AllocationDetailView> get copyWith => __$AllocationDetailViewCopyWithImpl<_AllocationDetailView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllocationDetailViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllocationDetailView&&(identical(other.allocatedOn, allocatedOn) || other.allocatedOn == allocatedOn)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.decisionId, decisionId) || other.decisionId == decisionId)&&(identical(other.fromId, fromId) || other.fromId == fromId)&&(identical(other.fromType, fromType) || other.fromType == fromType)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.reversal, reversal) || other.reversal == reversal)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedOn,amount,createdAt,createdByMembershipId,customer,decisionId,fromId,fromType,id,invoiceId,invoiceNumber,kind,note,number,paymentId,reversal,source,status);

@override
String toString() {
  return 'AllocationDetailView(allocatedOn: $allocatedOn, amount: $amount, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, customer: $customer, decisionId: $decisionId, fromId: $fromId, fromType: $fromType, id: $id, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber, kind: $kind, note: $note, number: $number, paymentId: $paymentId, reversal: $reversal, source: $source, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AllocationDetailViewCopyWith<$Res> implements $AllocationDetailViewCopyWith<$Res> {
  factory _$AllocationDetailViewCopyWith(_AllocationDetailView value, $Res Function(_AllocationDetailView) _then) = __$AllocationDetailViewCopyWithImpl;
@override @useResult
$Res call({
 String? allocatedOn, int? amount, DateTime? createdAt, String? createdByMembershipId, AllocationCustomerView? customer, String? decisionId, String? fromId, AllocationDetailViewFromType? fromType, String? id, String? invoiceId, String? invoiceNumber, AllocationDetailViewKind? kind, String? note, String? number, String? paymentId, AllocationReversalView? reversal, AllocationDetailViewSource? source, AllocationDetailViewStatus? status
});


@override $AllocationCustomerViewCopyWith<$Res>? get customer;@override $AllocationReversalViewCopyWith<$Res>? get reversal;

}
/// @nodoc
class __$AllocationDetailViewCopyWithImpl<$Res>
    implements _$AllocationDetailViewCopyWith<$Res> {
  __$AllocationDetailViewCopyWithImpl(this._self, this._then);

  final _AllocationDetailView _self;
  final $Res Function(_AllocationDetailView) _then;

/// Create a copy of AllocationDetailView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatedOn = freezed,Object? amount = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? customer = freezed,Object? decisionId = freezed,Object? fromId = freezed,Object? fromType = freezed,Object? id = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,Object? kind = freezed,Object? note = freezed,Object? number = freezed,Object? paymentId = freezed,Object? reversal = freezed,Object? source = freezed,Object? status = freezed,}) {
  return _then(_AllocationDetailView(
allocatedOn: freezed == allocatedOn ? _self.allocatedOn : allocatedOn // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as AllocationCustomerView?,decisionId: freezed == decisionId ? _self.decisionId : decisionId // ignore: cast_nullable_to_non_nullable
as String?,fromId: freezed == fromId ? _self.fromId : fromId // ignore: cast_nullable_to_non_nullable
as String?,fromType: freezed == fromType ? _self.fromType : fromType // ignore: cast_nullable_to_non_nullable
as AllocationDetailViewFromType?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AllocationDetailViewKind?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,reversal: freezed == reversal ? _self.reversal : reversal // ignore: cast_nullable_to_non_nullable
as AllocationReversalView?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as AllocationDetailViewSource?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AllocationDetailViewStatus?,
  ));
}

/// Create a copy of AllocationDetailView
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
}/// Create a copy of AllocationDetailView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AllocationReversalViewCopyWith<$Res>? get reversal {
    if (_self.reversal == null) {
    return null;
  }

  return $AllocationReversalViewCopyWith<$Res>(_self.reversal!, (value) {
    return _then(_self.copyWith(reversal: value));
  });
}
}

// dart format on
