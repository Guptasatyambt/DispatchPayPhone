// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_receipt_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashReceiptRequest {

/// parts of the receipt applied to the customer's open invoices; needs.
///                     <code>ALLOCATION_MANAGE</code>.
 List<AllocationRequest>? get allocations; int? get amount;/// a submitted CASH claim of the customer this answers
 String? get claimId; String? get customerId; String? get note;/// the date received, like 2026-12-01; today when omitted
 String? get receivedOn;
/// Create a copy of CashReceiptRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CashReceiptRequestCopyWith<CashReceiptRequest> get copyWith => _$CashReceiptRequestCopyWithImpl<CashReceiptRequest>(this as CashReceiptRequest, _$identity);

  /// Serializes this CashReceiptRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CashReceiptRequest&&const DeepCollectionEquality().equals(other.allocations, allocations)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.note, note) || other.note == note)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(allocations),amount,claimId,customerId,note,receivedOn);

@override
String toString() {
  return 'CashReceiptRequest(allocations: $allocations, amount: $amount, claimId: $claimId, customerId: $customerId, note: $note, receivedOn: $receivedOn)';
}


}

/// @nodoc
abstract mixin class $CashReceiptRequestCopyWith<$Res>  {
  factory $CashReceiptRequestCopyWith(CashReceiptRequest value, $Res Function(CashReceiptRequest) _then) = _$CashReceiptRequestCopyWithImpl;
@useResult
$Res call({
 List<AllocationRequest>? allocations, int? amount, String? claimId, String? customerId, String? note, String? receivedOn
});




}
/// @nodoc
class _$CashReceiptRequestCopyWithImpl<$Res>
    implements $CashReceiptRequestCopyWith<$Res> {
  _$CashReceiptRequestCopyWithImpl(this._self, this._then);

  final CashReceiptRequest _self;
  final $Res Function(CashReceiptRequest) _then;

/// Create a copy of CashReceiptRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocations = freezed,Object? amount = freezed,Object? claimId = freezed,Object? customerId = freezed,Object? note = freezed,Object? receivedOn = freezed,}) {
  return _then(_self.copyWith(
allocations: freezed == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationRequest>?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CashReceiptRequest].
extension CashReceiptRequestPatterns on CashReceiptRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CashReceiptRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CashReceiptRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CashReceiptRequest value)  $default,){
final _that = this;
switch (_that) {
case _CashReceiptRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CashReceiptRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CashReceiptRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AllocationRequest>? allocations,  int? amount,  String? claimId,  String? customerId,  String? note,  String? receivedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CashReceiptRequest() when $default != null:
return $default(_that.allocations,_that.amount,_that.claimId,_that.customerId,_that.note,_that.receivedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AllocationRequest>? allocations,  int? amount,  String? claimId,  String? customerId,  String? note,  String? receivedOn)  $default,) {final _that = this;
switch (_that) {
case _CashReceiptRequest():
return $default(_that.allocations,_that.amount,_that.claimId,_that.customerId,_that.note,_that.receivedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AllocationRequest>? allocations,  int? amount,  String? claimId,  String? customerId,  String? note,  String? receivedOn)?  $default,) {final _that = this;
switch (_that) {
case _CashReceiptRequest() when $default != null:
return $default(_that.allocations,_that.amount,_that.claimId,_that.customerId,_that.note,_that.receivedOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CashReceiptRequest implements CashReceiptRequest {
  const _CashReceiptRequest({final  List<AllocationRequest>? allocations, this.amount, this.claimId, this.customerId, this.note, this.receivedOn}): _allocations = allocations;
  factory _CashReceiptRequest.fromJson(Map<String, dynamic> json) => _$CashReceiptRequestFromJson(json);

/// parts of the receipt applied to the customer's open invoices; needs.
///                     <code>ALLOCATION_MANAGE</code>.
 final  List<AllocationRequest>? _allocations;
/// parts of the receipt applied to the customer's open invoices; needs.
///                     <code>ALLOCATION_MANAGE</code>.
@override List<AllocationRequest>? get allocations {
  final value = _allocations;
  if (value == null) return null;
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? amount;
/// a submitted CASH claim of the customer this answers
@override final  String? claimId;
@override final  String? customerId;
@override final  String? note;
/// the date received, like 2026-12-01; today when omitted
@override final  String? receivedOn;

/// Create a copy of CashReceiptRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CashReceiptRequestCopyWith<_CashReceiptRequest> get copyWith => __$CashReceiptRequestCopyWithImpl<_CashReceiptRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CashReceiptRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CashReceiptRequest&&const DeepCollectionEquality().equals(other._allocations, _allocations)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.note, note) || other.note == note)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_allocations),amount,claimId,customerId,note,receivedOn);

@override
String toString() {
  return 'CashReceiptRequest(allocations: $allocations, amount: $amount, claimId: $claimId, customerId: $customerId, note: $note, receivedOn: $receivedOn)';
}


}

/// @nodoc
abstract mixin class _$CashReceiptRequestCopyWith<$Res> implements $CashReceiptRequestCopyWith<$Res> {
  factory _$CashReceiptRequestCopyWith(_CashReceiptRequest value, $Res Function(_CashReceiptRequest) _then) = __$CashReceiptRequestCopyWithImpl;
@override @useResult
$Res call({
 List<AllocationRequest>? allocations, int? amount, String? claimId, String? customerId, String? note, String? receivedOn
});




}
/// @nodoc
class __$CashReceiptRequestCopyWithImpl<$Res>
    implements _$CashReceiptRequestCopyWith<$Res> {
  __$CashReceiptRequestCopyWithImpl(this._self, this._then);

  final _CashReceiptRequest _self;
  final $Res Function(_CashReceiptRequest) _then;

/// Create a copy of CashReceiptRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocations = freezed,Object? amount = freezed,Object? claimId = freezed,Object? customerId = freezed,Object? note = freezed,Object? receivedOn = freezed,}) {
  return _then(_CashReceiptRequest(
allocations: freezed == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationRequest>?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
