// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_line_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditLineView {

 int? get amount;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get baseQuantity; int? get discountAmount;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get discountPercent; String? get id; String? get invoiceLineId; int? get line; String? get priceUnit; String? get productId; String? get productName;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity; String? get returnLineId; String? get sku; int? get taxAmount;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get taxRate; int? get totalAmount; String? get unit; int? get unitPrice;
/// Create a copy of CreditLineView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditLineViewCopyWith<CreditLineView> get copyWith => _$CreditLineViewCopyWithImpl<CreditLineView>(this as CreditLineView, _$identity);

  /// Serializes this CreditLineView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditLineView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceLineId, invoiceLineId) || other.invoiceLineId == invoiceLineId)&&(identical(other.line, line) || other.line == line)&&(identical(other.priceUnit, priceUnit) || other.priceUnit == priceUnit)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.returnLineId, returnLineId) || other.returnLineId == returnLineId)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,baseQuantity,discountAmount,discountPercent,id,invoiceLineId,line,priceUnit,productId,productName,quantity,returnLineId,sku,taxAmount,taxRate,totalAmount,unit,unitPrice);

@override
String toString() {
  return 'CreditLineView(amount: $amount, baseQuantity: $baseQuantity, discountAmount: $discountAmount, discountPercent: $discountPercent, id: $id, invoiceLineId: $invoiceLineId, line: $line, priceUnit: $priceUnit, productId: $productId, productName: $productName, quantity: $quantity, returnLineId: $returnLineId, sku: $sku, taxAmount: $taxAmount, taxRate: $taxRate, totalAmount: $totalAmount, unit: $unit, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class $CreditLineViewCopyWith<$Res>  {
  factory $CreditLineViewCopyWith(CreditLineView value, $Res Function(CreditLineView) _then) = _$CreditLineViewCopyWithImpl;
@useResult
$Res call({
 int? amount, String? baseQuantity, int? discountAmount, String? discountPercent, String? id, String? invoiceLineId, int? line, String? priceUnit, String? productId, String? productName, String? quantity, String? returnLineId, String? sku, int? taxAmount, String? taxRate, int? totalAmount, String? unit, int? unitPrice
});




}
/// @nodoc
class _$CreditLineViewCopyWithImpl<$Res>
    implements $CreditLineViewCopyWith<$Res> {
  _$CreditLineViewCopyWithImpl(this._self, this._then);

  final CreditLineView _self;
  final $Res Function(CreditLineView) _then;

/// Create a copy of CreditLineView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? baseQuantity = freezed,Object? discountAmount = freezed,Object? discountPercent = freezed,Object? id = freezed,Object? invoiceLineId = freezed,Object? line = freezed,Object? priceUnit = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? returnLineId = freezed,Object? sku = freezed,Object? taxAmount = freezed,Object? taxRate = freezed,Object? totalAmount = freezed,Object? unit = freezed,Object? unitPrice = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,discountPercent: freezed == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceLineId: freezed == invoiceLineId ? _self.invoiceLineId : invoiceLineId // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,priceUnit: freezed == priceUnit ? _self.priceUnit : priceUnit // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,returnLineId: freezed == returnLineId ? _self.returnLineId : returnLineId // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int?,taxRate: freezed == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as String?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditLineView].
extension CreditLineViewPatterns on CreditLineView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditLineView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditLineView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditLineView value)  $default,){
final _that = this;
switch (_that) {
case _CreditLineView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditLineView value)?  $default,){
final _that = this;
switch (_that) {
case _CreditLineView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? baseQuantity,  int? discountAmount,  String? discountPercent,  String? id,  String? invoiceLineId,  int? line,  String? priceUnit,  String? productId,  String? productName,  String? quantity,  String? returnLineId,  String? sku,  int? taxAmount,  String? taxRate,  int? totalAmount,  String? unit,  int? unitPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditLineView() when $default != null:
return $default(_that.amount,_that.baseQuantity,_that.discountAmount,_that.discountPercent,_that.id,_that.invoiceLineId,_that.line,_that.priceUnit,_that.productId,_that.productName,_that.quantity,_that.returnLineId,_that.sku,_that.taxAmount,_that.taxRate,_that.totalAmount,_that.unit,_that.unitPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? baseQuantity,  int? discountAmount,  String? discountPercent,  String? id,  String? invoiceLineId,  int? line,  String? priceUnit,  String? productId,  String? productName,  String? quantity,  String? returnLineId,  String? sku,  int? taxAmount,  String? taxRate,  int? totalAmount,  String? unit,  int? unitPrice)  $default,) {final _that = this;
switch (_that) {
case _CreditLineView():
return $default(_that.amount,_that.baseQuantity,_that.discountAmount,_that.discountPercent,_that.id,_that.invoiceLineId,_that.line,_that.priceUnit,_that.productId,_that.productName,_that.quantity,_that.returnLineId,_that.sku,_that.taxAmount,_that.taxRate,_that.totalAmount,_that.unit,_that.unitPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? baseQuantity,  int? discountAmount,  String? discountPercent,  String? id,  String? invoiceLineId,  int? line,  String? priceUnit,  String? productId,  String? productName,  String? quantity,  String? returnLineId,  String? sku,  int? taxAmount,  String? taxRate,  int? totalAmount,  String? unit,  int? unitPrice)?  $default,) {final _that = this;
switch (_that) {
case _CreditLineView() when $default != null:
return $default(_that.amount,_that.baseQuantity,_that.discountAmount,_that.discountPercent,_that.id,_that.invoiceLineId,_that.line,_that.priceUnit,_that.productId,_that.productName,_that.quantity,_that.returnLineId,_that.sku,_that.taxAmount,_that.taxRate,_that.totalAmount,_that.unit,_that.unitPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditLineView implements CreditLineView {
  const _CreditLineView({this.amount, this.baseQuantity, this.discountAmount, this.discountPercent, this.id, this.invoiceLineId, this.line, this.priceUnit, this.productId, this.productName, this.quantity, this.returnLineId, this.sku, this.taxAmount, this.taxRate, this.totalAmount, this.unit, this.unitPrice});
  factory _CreditLineView.fromJson(Map<String, dynamic> json) => _$CreditLineViewFromJson(json);

@override final  int? amount;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? baseQuantity;
@override final  int? discountAmount;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? discountPercent;
@override final  String? id;
@override final  String? invoiceLineId;
@override final  int? line;
@override final  String? priceUnit;
@override final  String? productId;
@override final  String? productName;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
@override final  String? returnLineId;
@override final  String? sku;
@override final  int? taxAmount;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? taxRate;
@override final  int? totalAmount;
@override final  String? unit;
@override final  int? unitPrice;

/// Create a copy of CreditLineView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditLineViewCopyWith<_CreditLineView> get copyWith => __$CreditLineViewCopyWithImpl<_CreditLineView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditLineViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditLineView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceLineId, invoiceLineId) || other.invoiceLineId == invoiceLineId)&&(identical(other.line, line) || other.line == line)&&(identical(other.priceUnit, priceUnit) || other.priceUnit == priceUnit)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.returnLineId, returnLineId) || other.returnLineId == returnLineId)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,baseQuantity,discountAmount,discountPercent,id,invoiceLineId,line,priceUnit,productId,productName,quantity,returnLineId,sku,taxAmount,taxRate,totalAmount,unit,unitPrice);

@override
String toString() {
  return 'CreditLineView(amount: $amount, baseQuantity: $baseQuantity, discountAmount: $discountAmount, discountPercent: $discountPercent, id: $id, invoiceLineId: $invoiceLineId, line: $line, priceUnit: $priceUnit, productId: $productId, productName: $productName, quantity: $quantity, returnLineId: $returnLineId, sku: $sku, taxAmount: $taxAmount, taxRate: $taxRate, totalAmount: $totalAmount, unit: $unit, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class _$CreditLineViewCopyWith<$Res> implements $CreditLineViewCopyWith<$Res> {
  factory _$CreditLineViewCopyWith(_CreditLineView value, $Res Function(_CreditLineView) _then) = __$CreditLineViewCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? baseQuantity, int? discountAmount, String? discountPercent, String? id, String? invoiceLineId, int? line, String? priceUnit, String? productId, String? productName, String? quantity, String? returnLineId, String? sku, int? taxAmount, String? taxRate, int? totalAmount, String? unit, int? unitPrice
});




}
/// @nodoc
class __$CreditLineViewCopyWithImpl<$Res>
    implements _$CreditLineViewCopyWith<$Res> {
  __$CreditLineViewCopyWithImpl(this._self, this._then);

  final _CreditLineView _self;
  final $Res Function(_CreditLineView) _then;

/// Create a copy of CreditLineView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? baseQuantity = freezed,Object? discountAmount = freezed,Object? discountPercent = freezed,Object? id = freezed,Object? invoiceLineId = freezed,Object? line = freezed,Object? priceUnit = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? returnLineId = freezed,Object? sku = freezed,Object? taxAmount = freezed,Object? taxRate = freezed,Object? totalAmount = freezed,Object? unit = freezed,Object? unitPrice = freezed,}) {
  return _then(_CreditLineView(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,discountPercent: freezed == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceLineId: freezed == invoiceLineId ? _self.invoiceLineId : invoiceLineId // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,priceUnit: freezed == priceUnit ? _self.priceUnit : priceUnit // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,returnLineId: freezed == returnLineId ? _self.returnLineId : returnLineId // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int?,taxRate: freezed == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as String?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
