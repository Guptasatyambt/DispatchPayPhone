// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'issue_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IssueLineRequest {

 String get productId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String get quantity;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get discountPercent;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get taxRate; String? get unit; int? get unitPrice;
/// Create a copy of IssueLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssueLineRequestCopyWith<IssueLineRequest> get copyWith => _$IssueLineRequestCopyWithImpl<IssueLineRequest>(this as IssueLineRequest, _$identity);

  /// Serializes this IssueLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssueLineRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,quantity,discountPercent,taxRate,unit,unitPrice);

@override
String toString() {
  return 'IssueLineRequest(productId: $productId, quantity: $quantity, discountPercent: $discountPercent, taxRate: $taxRate, unit: $unit, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class $IssueLineRequestCopyWith<$Res>  {
  factory $IssueLineRequestCopyWith(IssueLineRequest value, $Res Function(IssueLineRequest) _then) = _$IssueLineRequestCopyWithImpl;
@useResult
$Res call({
 String productId, String quantity, String? discountPercent, String? taxRate, String? unit, int? unitPrice
});




}
/// @nodoc
class _$IssueLineRequestCopyWithImpl<$Res>
    implements $IssueLineRequestCopyWith<$Res> {
  _$IssueLineRequestCopyWithImpl(this._self, this._then);

  final IssueLineRequest _self;
  final $Res Function(IssueLineRequest) _then;

/// Create a copy of IssueLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? quantity = null,Object? discountPercent = freezed,Object? taxRate = freezed,Object? unit = freezed,Object? unitPrice = freezed,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,discountPercent: freezed == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as String?,taxRate: freezed == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [IssueLineRequest].
extension IssueLineRequestPatterns on IssueLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssueLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssueLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssueLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _IssueLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssueLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _IssueLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String quantity,  String? discountPercent,  String? taxRate,  String? unit,  int? unitPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssueLineRequest() when $default != null:
return $default(_that.productId,_that.quantity,_that.discountPercent,_that.taxRate,_that.unit,_that.unitPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String quantity,  String? discountPercent,  String? taxRate,  String? unit,  int? unitPrice)  $default,) {final _that = this;
switch (_that) {
case _IssueLineRequest():
return $default(_that.productId,_that.quantity,_that.discountPercent,_that.taxRate,_that.unit,_that.unitPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String quantity,  String? discountPercent,  String? taxRate,  String? unit,  int? unitPrice)?  $default,) {final _that = this;
switch (_that) {
case _IssueLineRequest() when $default != null:
return $default(_that.productId,_that.quantity,_that.discountPercent,_that.taxRate,_that.unit,_that.unitPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IssueLineRequest implements IssueLineRequest {
  const _IssueLineRequest({required this.productId, required this.quantity, this.discountPercent, this.taxRate, this.unit, this.unitPrice});
  factory _IssueLineRequest.fromJson(Map<String, dynamic> json) => _$IssueLineRequestFromJson(json);

@override final  String productId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String quantity;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? discountPercent;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? taxRate;
@override final  String? unit;
@override final  int? unitPrice;

/// Create a copy of IssueLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssueLineRequestCopyWith<_IssueLineRequest> get copyWith => __$IssueLineRequestCopyWithImpl<_IssueLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IssueLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssueLineRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,quantity,discountPercent,taxRate,unit,unitPrice);

@override
String toString() {
  return 'IssueLineRequest(productId: $productId, quantity: $quantity, discountPercent: $discountPercent, taxRate: $taxRate, unit: $unit, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class _$IssueLineRequestCopyWith<$Res> implements $IssueLineRequestCopyWith<$Res> {
  factory _$IssueLineRequestCopyWith(_IssueLineRequest value, $Res Function(_IssueLineRequest) _then) = __$IssueLineRequestCopyWithImpl;
@override @useResult
$Res call({
 String productId, String quantity, String? discountPercent, String? taxRate, String? unit, int? unitPrice
});




}
/// @nodoc
class __$IssueLineRequestCopyWithImpl<$Res>
    implements _$IssueLineRequestCopyWith<$Res> {
  __$IssueLineRequestCopyWithImpl(this._self, this._then);

  final _IssueLineRequest _self;
  final $Res Function(_IssueLineRequest) _then;

/// Create a copy of IssueLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? quantity = null,Object? discountPercent = freezed,Object? taxRate = freezed,Object? unit = freezed,Object? unitPrice = freezed,}) {
  return _then(_IssueLineRequest(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,discountPercent: freezed == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as String?,taxRate: freezed == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
