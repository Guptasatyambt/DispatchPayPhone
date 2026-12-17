// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_line_price_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvoiceLinePriceRequest {

 String get invoiceLineId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get discountPercent;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get taxRate; int? get unitPrice;
/// Create a copy of InvoiceLinePriceRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceLinePriceRequestCopyWith<InvoiceLinePriceRequest> get copyWith => _$InvoiceLinePriceRequestCopyWithImpl<InvoiceLinePriceRequest>(this as InvoiceLinePriceRequest, _$identity);

  /// Serializes this InvoiceLinePriceRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceLinePriceRequest&&(identical(other.invoiceLineId, invoiceLineId) || other.invoiceLineId == invoiceLineId)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,invoiceLineId,discountPercent,taxRate,unitPrice);

@override
String toString() {
  return 'InvoiceLinePriceRequest(invoiceLineId: $invoiceLineId, discountPercent: $discountPercent, taxRate: $taxRate, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class $InvoiceLinePriceRequestCopyWith<$Res>  {
  factory $InvoiceLinePriceRequestCopyWith(InvoiceLinePriceRequest value, $Res Function(InvoiceLinePriceRequest) _then) = _$InvoiceLinePriceRequestCopyWithImpl;
@useResult
$Res call({
 String invoiceLineId, String? discountPercent, String? taxRate, int? unitPrice
});




}
/// @nodoc
class _$InvoiceLinePriceRequestCopyWithImpl<$Res>
    implements $InvoiceLinePriceRequestCopyWith<$Res> {
  _$InvoiceLinePriceRequestCopyWithImpl(this._self, this._then);

  final InvoiceLinePriceRequest _self;
  final $Res Function(InvoiceLinePriceRequest) _then;

/// Create a copy of InvoiceLinePriceRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? invoiceLineId = null,Object? discountPercent = freezed,Object? taxRate = freezed,Object? unitPrice = freezed,}) {
  return _then(_self.copyWith(
invoiceLineId: null == invoiceLineId ? _self.invoiceLineId : invoiceLineId // ignore: cast_nullable_to_non_nullable
as String,discountPercent: freezed == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as String?,taxRate: freezed == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvoiceLinePriceRequest].
extension InvoiceLinePriceRequestPatterns on InvoiceLinePriceRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceLinePriceRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceLinePriceRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceLinePriceRequest value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceLinePriceRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceLinePriceRequest value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceLinePriceRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String invoiceLineId,  String? discountPercent,  String? taxRate,  int? unitPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvoiceLinePriceRequest() when $default != null:
return $default(_that.invoiceLineId,_that.discountPercent,_that.taxRate,_that.unitPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String invoiceLineId,  String? discountPercent,  String? taxRate,  int? unitPrice)  $default,) {final _that = this;
switch (_that) {
case _InvoiceLinePriceRequest():
return $default(_that.invoiceLineId,_that.discountPercent,_that.taxRate,_that.unitPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String invoiceLineId,  String? discountPercent,  String? taxRate,  int? unitPrice)?  $default,) {final _that = this;
switch (_that) {
case _InvoiceLinePriceRequest() when $default != null:
return $default(_that.invoiceLineId,_that.discountPercent,_that.taxRate,_that.unitPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvoiceLinePriceRequest implements InvoiceLinePriceRequest {
  const _InvoiceLinePriceRequest({required this.invoiceLineId, this.discountPercent, this.taxRate, this.unitPrice});
  factory _InvoiceLinePriceRequest.fromJson(Map<String, dynamic> json) => _$InvoiceLinePriceRequestFromJson(json);

@override final  String invoiceLineId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? discountPercent;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? taxRate;
@override final  int? unitPrice;

/// Create a copy of InvoiceLinePriceRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceLinePriceRequestCopyWith<_InvoiceLinePriceRequest> get copyWith => __$InvoiceLinePriceRequestCopyWithImpl<_InvoiceLinePriceRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceLinePriceRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceLinePriceRequest&&(identical(other.invoiceLineId, invoiceLineId) || other.invoiceLineId == invoiceLineId)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,invoiceLineId,discountPercent,taxRate,unitPrice);

@override
String toString() {
  return 'InvoiceLinePriceRequest(invoiceLineId: $invoiceLineId, discountPercent: $discountPercent, taxRate: $taxRate, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class _$InvoiceLinePriceRequestCopyWith<$Res> implements $InvoiceLinePriceRequestCopyWith<$Res> {
  factory _$InvoiceLinePriceRequestCopyWith(_InvoiceLinePriceRequest value, $Res Function(_InvoiceLinePriceRequest) _then) = __$InvoiceLinePriceRequestCopyWithImpl;
@override @useResult
$Res call({
 String invoiceLineId, String? discountPercent, String? taxRate, int? unitPrice
});




}
/// @nodoc
class __$InvoiceLinePriceRequestCopyWithImpl<$Res>
    implements _$InvoiceLinePriceRequestCopyWith<$Res> {
  __$InvoiceLinePriceRequestCopyWithImpl(this._self, this._then);

  final _InvoiceLinePriceRequest _self;
  final $Res Function(_InvoiceLinePriceRequest) _then;

/// Create a copy of InvoiceLinePriceRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? invoiceLineId = null,Object? discountPercent = freezed,Object? taxRate = freezed,Object? unitPrice = freezed,}) {
  return _then(_InvoiceLinePriceRequest(
invoiceLineId: null == invoiceLineId ? _self.invoiceLineId : invoiceLineId // ignore: cast_nullable_to_non_nullable
as String,discountPercent: freezed == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as String?,taxRate: freezed == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
