// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_claim_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentClaimRequest {

 int? get amount; String? get customerId;/// invoices of the customer this is meant to pay, as matching hints
 List<ClaimedInvoiceRequest>? get invoices;/// one of {@link PaymentMethod PaymentMethod}
 String? get method; String? get note;/// the date paid, like 2026-12-01; today when omitted
 String? get paidOn;/// UTR, transaction id or cheque number; required for UPI, BANK_TRANSFER, CHEQUE
 String? get reference;
/// Create a copy of PaymentClaimRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentClaimRequestCopyWith<PaymentClaimRequest> get copyWith => _$PaymentClaimRequestCopyWithImpl<PaymentClaimRequest>(this as PaymentClaimRequest, _$identity);

  /// Serializes this PaymentClaimRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentClaimRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other.invoices, invoices)&&(identical(other.method, method) || other.method == method)&&(identical(other.note, note) || other.note == note)&&(identical(other.paidOn, paidOn) || other.paidOn == paidOn)&&(identical(other.reference, reference) || other.reference == reference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,customerId,const DeepCollectionEquality().hash(invoices),method,note,paidOn,reference);

@override
String toString() {
  return 'PaymentClaimRequest(amount: $amount, customerId: $customerId, invoices: $invoices, method: $method, note: $note, paidOn: $paidOn, reference: $reference)';
}


}

/// @nodoc
abstract mixin class $PaymentClaimRequestCopyWith<$Res>  {
  factory $PaymentClaimRequestCopyWith(PaymentClaimRequest value, $Res Function(PaymentClaimRequest) _then) = _$PaymentClaimRequestCopyWithImpl;
@useResult
$Res call({
 int? amount, String? customerId, List<ClaimedInvoiceRequest>? invoices, String? method, String? note, String? paidOn, String? reference
});




}
/// @nodoc
class _$PaymentClaimRequestCopyWithImpl<$Res>
    implements $PaymentClaimRequestCopyWith<$Res> {
  _$PaymentClaimRequestCopyWithImpl(this._self, this._then);

  final PaymentClaimRequest _self;
  final $Res Function(PaymentClaimRequest) _then;

/// Create a copy of PaymentClaimRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? customerId = freezed,Object? invoices = freezed,Object? method = freezed,Object? note = freezed,Object? paidOn = freezed,Object? reference = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,invoices: freezed == invoices ? _self.invoices : invoices // ignore: cast_nullable_to_non_nullable
as List<ClaimedInvoiceRequest>?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,paidOn: freezed == paidOn ? _self.paidOn : paidOn // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentClaimRequest].
extension PaymentClaimRequestPatterns on PaymentClaimRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentClaimRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentClaimRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentClaimRequest value)  $default,){
final _that = this;
switch (_that) {
case _PaymentClaimRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentClaimRequest value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentClaimRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? customerId,  List<ClaimedInvoiceRequest>? invoices,  String? method,  String? note,  String? paidOn,  String? reference)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentClaimRequest() when $default != null:
return $default(_that.amount,_that.customerId,_that.invoices,_that.method,_that.note,_that.paidOn,_that.reference);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? customerId,  List<ClaimedInvoiceRequest>? invoices,  String? method,  String? note,  String? paidOn,  String? reference)  $default,) {final _that = this;
switch (_that) {
case _PaymentClaimRequest():
return $default(_that.amount,_that.customerId,_that.invoices,_that.method,_that.note,_that.paidOn,_that.reference);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? customerId,  List<ClaimedInvoiceRequest>? invoices,  String? method,  String? note,  String? paidOn,  String? reference)?  $default,) {final _that = this;
switch (_that) {
case _PaymentClaimRequest() when $default != null:
return $default(_that.amount,_that.customerId,_that.invoices,_that.method,_that.note,_that.paidOn,_that.reference);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentClaimRequest implements PaymentClaimRequest {
  const _PaymentClaimRequest({this.amount, this.customerId, final  List<ClaimedInvoiceRequest>? invoices, this.method, this.note, this.paidOn, this.reference}): _invoices = invoices;
  factory _PaymentClaimRequest.fromJson(Map<String, dynamic> json) => _$PaymentClaimRequestFromJson(json);

@override final  int? amount;
@override final  String? customerId;
/// invoices of the customer this is meant to pay, as matching hints
 final  List<ClaimedInvoiceRequest>? _invoices;
/// invoices of the customer this is meant to pay, as matching hints
@override List<ClaimedInvoiceRequest>? get invoices {
  final value = _invoices;
  if (value == null) return null;
  if (_invoices is EqualUnmodifiableListView) return _invoices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// one of {@link PaymentMethod PaymentMethod}
@override final  String? method;
@override final  String? note;
/// the date paid, like 2026-12-01; today when omitted
@override final  String? paidOn;
/// UTR, transaction id or cheque number; required for UPI, BANK_TRANSFER, CHEQUE
@override final  String? reference;

/// Create a copy of PaymentClaimRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentClaimRequestCopyWith<_PaymentClaimRequest> get copyWith => __$PaymentClaimRequestCopyWithImpl<_PaymentClaimRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentClaimRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentClaimRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other._invoices, _invoices)&&(identical(other.method, method) || other.method == method)&&(identical(other.note, note) || other.note == note)&&(identical(other.paidOn, paidOn) || other.paidOn == paidOn)&&(identical(other.reference, reference) || other.reference == reference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,customerId,const DeepCollectionEquality().hash(_invoices),method,note,paidOn,reference);

@override
String toString() {
  return 'PaymentClaimRequest(amount: $amount, customerId: $customerId, invoices: $invoices, method: $method, note: $note, paidOn: $paidOn, reference: $reference)';
}


}

/// @nodoc
abstract mixin class _$PaymentClaimRequestCopyWith<$Res> implements $PaymentClaimRequestCopyWith<$Res> {
  factory _$PaymentClaimRequestCopyWith(_PaymentClaimRequest value, $Res Function(_PaymentClaimRequest) _then) = __$PaymentClaimRequestCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? customerId, List<ClaimedInvoiceRequest>? invoices, String? method, String? note, String? paidOn, String? reference
});




}
/// @nodoc
class __$PaymentClaimRequestCopyWithImpl<$Res>
    implements _$PaymentClaimRequestCopyWith<$Res> {
  __$PaymentClaimRequestCopyWithImpl(this._self, this._then);

  final _PaymentClaimRequest _self;
  final $Res Function(_PaymentClaimRequest) _then;

/// Create a copy of PaymentClaimRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? customerId = freezed,Object? invoices = freezed,Object? method = freezed,Object? note = freezed,Object? paidOn = freezed,Object? reference = freezed,}) {
  return _then(_PaymentClaimRequest(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,invoices: freezed == invoices ? _self._invoices : invoices // ignore: cast_nullable_to_non_nullable
as List<ClaimedInvoiceRequest>?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,paidOn: freezed == paidOn ? _self.paidOn : paidOn // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
