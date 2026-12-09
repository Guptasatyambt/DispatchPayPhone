// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_line_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderLineView {

 int? get amount;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get baseQuantity; String? get baseUnit;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get cancelledQuantity; int? get discount;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get discountPercent;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get dispatchedQuantity;/// <code>unitPrice</code>, or on a draft the product's current price per <code>unit</code>
 int? get effectiveUnitPrice; String? get id; int? get line; String? get productId; String? get productName;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get remainingQuantity; String? get sku; int? get tax;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get taxRate; int? get total; String? get unit;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get unitFactor;/// the line's own price; on a confirmed order, the committed price
 int? get unitPrice;
/// Create a copy of OrderLineView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderLineViewCopyWith<OrderLineView> get copyWith => _$OrderLineViewCopyWithImpl<OrderLineView>(this as OrderLineView, _$identity);

  /// Serializes this OrderLineView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderLineView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.cancelledQuantity, cancelledQuantity) || other.cancelledQuantity == cancelledQuantity)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.dispatchedQuantity, dispatchedQuantity) || other.dispatchedQuantity == dispatchedQuantity)&&(identical(other.effectiveUnitPrice, effectiveUnitPrice) || other.effectiveUnitPrice == effectiveUnitPrice)&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.remainingQuantity, remainingQuantity) || other.remainingQuantity == remainingQuantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.tax, tax) || other.tax == tax)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.total, total) || other.total == total)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,amount,baseQuantity,baseUnit,cancelledQuantity,discount,discountPercent,dispatchedQuantity,effectiveUnitPrice,id,line,productId,productName,quantity,remainingQuantity,sku,tax,taxRate,total,unit,unitFactor,unitPrice]);

@override
String toString() {
  return 'OrderLineView(amount: $amount, baseQuantity: $baseQuantity, baseUnit: $baseUnit, cancelledQuantity: $cancelledQuantity, discount: $discount, discountPercent: $discountPercent, dispatchedQuantity: $dispatchedQuantity, effectiveUnitPrice: $effectiveUnitPrice, id: $id, line: $line, productId: $productId, productName: $productName, quantity: $quantity, remainingQuantity: $remainingQuantity, sku: $sku, tax: $tax, taxRate: $taxRate, total: $total, unit: $unit, unitFactor: $unitFactor, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class $OrderLineViewCopyWith<$Res>  {
  factory $OrderLineViewCopyWith(OrderLineView value, $Res Function(OrderLineView) _then) = _$OrderLineViewCopyWithImpl;
@useResult
$Res call({
 int? amount, String? baseQuantity, String? baseUnit, String? cancelledQuantity, int? discount, String? discountPercent, String? dispatchedQuantity, int? effectiveUnitPrice, String? id, int? line, String? productId, String? productName, String? quantity, String? remainingQuantity, String? sku, int? tax, String? taxRate, int? total, String? unit, String? unitFactor, int? unitPrice
});




}
/// @nodoc
class _$OrderLineViewCopyWithImpl<$Res>
    implements $OrderLineViewCopyWith<$Res> {
  _$OrderLineViewCopyWithImpl(this._self, this._then);

  final OrderLineView _self;
  final $Res Function(OrderLineView) _then;

/// Create a copy of OrderLineView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? baseQuantity = freezed,Object? baseUnit = freezed,Object? cancelledQuantity = freezed,Object? discount = freezed,Object? discountPercent = freezed,Object? dispatchedQuantity = freezed,Object? effectiveUnitPrice = freezed,Object? id = freezed,Object? line = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? remainingQuantity = freezed,Object? sku = freezed,Object? tax = freezed,Object? taxRate = freezed,Object? total = freezed,Object? unit = freezed,Object? unitFactor = freezed,Object? unitPrice = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,cancelledQuantity: freezed == cancelledQuantity ? _self.cancelledQuantity : cancelledQuantity // ignore: cast_nullable_to_non_nullable
as String?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as int?,discountPercent: freezed == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as String?,dispatchedQuantity: freezed == dispatchedQuantity ? _self.dispatchedQuantity : dispatchedQuantity // ignore: cast_nullable_to_non_nullable
as String?,effectiveUnitPrice: freezed == effectiveUnitPrice ? _self.effectiveUnitPrice : effectiveUnitPrice // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,remainingQuantity: freezed == remainingQuantity ? _self.remainingQuantity : remainingQuantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,tax: freezed == tax ? _self.tax : tax // ignore: cast_nullable_to_non_nullable
as int?,taxRate: freezed == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as String?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderLineView].
extension OrderLineViewPatterns on OrderLineView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderLineView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderLineView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderLineView value)  $default,){
final _that = this;
switch (_that) {
case _OrderLineView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderLineView value)?  $default,){
final _that = this;
switch (_that) {
case _OrderLineView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? baseQuantity,  String? baseUnit,  String? cancelledQuantity,  int? discount,  String? discountPercent,  String? dispatchedQuantity,  int? effectiveUnitPrice,  String? id,  int? line,  String? productId,  String? productName,  String? quantity,  String? remainingQuantity,  String? sku,  int? tax,  String? taxRate,  int? total,  String? unit,  String? unitFactor,  int? unitPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderLineView() when $default != null:
return $default(_that.amount,_that.baseQuantity,_that.baseUnit,_that.cancelledQuantity,_that.discount,_that.discountPercent,_that.dispatchedQuantity,_that.effectiveUnitPrice,_that.id,_that.line,_that.productId,_that.productName,_that.quantity,_that.remainingQuantity,_that.sku,_that.tax,_that.taxRate,_that.total,_that.unit,_that.unitFactor,_that.unitPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? baseQuantity,  String? baseUnit,  String? cancelledQuantity,  int? discount,  String? discountPercent,  String? dispatchedQuantity,  int? effectiveUnitPrice,  String? id,  int? line,  String? productId,  String? productName,  String? quantity,  String? remainingQuantity,  String? sku,  int? tax,  String? taxRate,  int? total,  String? unit,  String? unitFactor,  int? unitPrice)  $default,) {final _that = this;
switch (_that) {
case _OrderLineView():
return $default(_that.amount,_that.baseQuantity,_that.baseUnit,_that.cancelledQuantity,_that.discount,_that.discountPercent,_that.dispatchedQuantity,_that.effectiveUnitPrice,_that.id,_that.line,_that.productId,_that.productName,_that.quantity,_that.remainingQuantity,_that.sku,_that.tax,_that.taxRate,_that.total,_that.unit,_that.unitFactor,_that.unitPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? baseQuantity,  String? baseUnit,  String? cancelledQuantity,  int? discount,  String? discountPercent,  String? dispatchedQuantity,  int? effectiveUnitPrice,  String? id,  int? line,  String? productId,  String? productName,  String? quantity,  String? remainingQuantity,  String? sku,  int? tax,  String? taxRate,  int? total,  String? unit,  String? unitFactor,  int? unitPrice)?  $default,) {final _that = this;
switch (_that) {
case _OrderLineView() when $default != null:
return $default(_that.amount,_that.baseQuantity,_that.baseUnit,_that.cancelledQuantity,_that.discount,_that.discountPercent,_that.dispatchedQuantity,_that.effectiveUnitPrice,_that.id,_that.line,_that.productId,_that.productName,_that.quantity,_that.remainingQuantity,_that.sku,_that.tax,_that.taxRate,_that.total,_that.unit,_that.unitFactor,_that.unitPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderLineView implements OrderLineView {
  const _OrderLineView({this.amount, this.baseQuantity, this.baseUnit, this.cancelledQuantity, this.discount, this.discountPercent, this.dispatchedQuantity, this.effectiveUnitPrice, this.id, this.line, this.productId, this.productName, this.quantity, this.remainingQuantity, this.sku, this.tax, this.taxRate, this.total, this.unit, this.unitFactor, this.unitPrice});
  factory _OrderLineView.fromJson(Map<String, dynamic> json) => _$OrderLineViewFromJson(json);

@override final  int? amount;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? baseQuantity;
@override final  String? baseUnit;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? cancelledQuantity;
@override final  int? discount;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? discountPercent;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? dispatchedQuantity;
/// <code>unitPrice</code>, or on a draft the product's current price per <code>unit</code>
@override final  int? effectiveUnitPrice;
@override final  String? id;
@override final  int? line;
@override final  String? productId;
@override final  String? productName;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? remainingQuantity;
@override final  String? sku;
@override final  int? tax;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? taxRate;
@override final  int? total;
@override final  String? unit;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? unitFactor;
/// the line's own price; on a confirmed order, the committed price
@override final  int? unitPrice;

/// Create a copy of OrderLineView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderLineViewCopyWith<_OrderLineView> get copyWith => __$OrderLineViewCopyWithImpl<_OrderLineView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderLineViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderLineView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.cancelledQuantity, cancelledQuantity) || other.cancelledQuantity == cancelledQuantity)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.dispatchedQuantity, dispatchedQuantity) || other.dispatchedQuantity == dispatchedQuantity)&&(identical(other.effectiveUnitPrice, effectiveUnitPrice) || other.effectiveUnitPrice == effectiveUnitPrice)&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.remainingQuantity, remainingQuantity) || other.remainingQuantity == remainingQuantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.tax, tax) || other.tax == tax)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.total, total) || other.total == total)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,amount,baseQuantity,baseUnit,cancelledQuantity,discount,discountPercent,dispatchedQuantity,effectiveUnitPrice,id,line,productId,productName,quantity,remainingQuantity,sku,tax,taxRate,total,unit,unitFactor,unitPrice]);

@override
String toString() {
  return 'OrderLineView(amount: $amount, baseQuantity: $baseQuantity, baseUnit: $baseUnit, cancelledQuantity: $cancelledQuantity, discount: $discount, discountPercent: $discountPercent, dispatchedQuantity: $dispatchedQuantity, effectiveUnitPrice: $effectiveUnitPrice, id: $id, line: $line, productId: $productId, productName: $productName, quantity: $quantity, remainingQuantity: $remainingQuantity, sku: $sku, tax: $tax, taxRate: $taxRate, total: $total, unit: $unit, unitFactor: $unitFactor, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class _$OrderLineViewCopyWith<$Res> implements $OrderLineViewCopyWith<$Res> {
  factory _$OrderLineViewCopyWith(_OrderLineView value, $Res Function(_OrderLineView) _then) = __$OrderLineViewCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? baseQuantity, String? baseUnit, String? cancelledQuantity, int? discount, String? discountPercent, String? dispatchedQuantity, int? effectiveUnitPrice, String? id, int? line, String? productId, String? productName, String? quantity, String? remainingQuantity, String? sku, int? tax, String? taxRate, int? total, String? unit, String? unitFactor, int? unitPrice
});




}
/// @nodoc
class __$OrderLineViewCopyWithImpl<$Res>
    implements _$OrderLineViewCopyWith<$Res> {
  __$OrderLineViewCopyWithImpl(this._self, this._then);

  final _OrderLineView _self;
  final $Res Function(_OrderLineView) _then;

/// Create a copy of OrderLineView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? baseQuantity = freezed,Object? baseUnit = freezed,Object? cancelledQuantity = freezed,Object? discount = freezed,Object? discountPercent = freezed,Object? dispatchedQuantity = freezed,Object? effectiveUnitPrice = freezed,Object? id = freezed,Object? line = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? remainingQuantity = freezed,Object? sku = freezed,Object? tax = freezed,Object? taxRate = freezed,Object? total = freezed,Object? unit = freezed,Object? unitFactor = freezed,Object? unitPrice = freezed,}) {
  return _then(_OrderLineView(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,cancelledQuantity: freezed == cancelledQuantity ? _self.cancelledQuantity : cancelledQuantity // ignore: cast_nullable_to_non_nullable
as String?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as int?,discountPercent: freezed == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as String?,dispatchedQuantity: freezed == dispatchedQuantity ? _self.dispatchedQuantity : dispatchedQuantity // ignore: cast_nullable_to_non_nullable
as String?,effectiveUnitPrice: freezed == effectiveUnitPrice ? _self.effectiveUnitPrice : effectiveUnitPrice // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,remainingQuantity: freezed == remainingQuantity ? _self.remainingQuantity : remainingQuantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,tax: freezed == tax ? _self.tax : tax // ignore: cast_nullable_to_non_nullable
as int?,taxRate: freezed == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as String?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
