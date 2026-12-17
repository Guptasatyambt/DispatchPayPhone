// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_line_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvoiceLineView {

 int? get amount;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get baseQuantity; String? get baseUnit; int? get discountAmount;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get discountPercent;/// the dispatch line it bills; <code>null</code> on an invoice entered by hand
 String? get dispatchLineId; String? get id; int? get line; String? get productId; String? get productName;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity; String? get sku; int? get taxAmount;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get taxRate; int? get totalAmount; String? get unit;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get unitFactor; int? get unitPrice;
/// Create a copy of InvoiceLineView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceLineViewCopyWith<InvoiceLineView> get copyWith => _$InvoiceLineViewCopyWithImpl<InvoiceLineView>(this as InvoiceLineView, _$identity);

  /// Serializes this InvoiceLineView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceLineView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.dispatchLineId, dispatchLineId) || other.dispatchLineId == dispatchLineId)&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,baseQuantity,baseUnit,discountAmount,discountPercent,dispatchLineId,id,line,productId,productName,quantity,sku,taxAmount,taxRate,totalAmount,unit,unitFactor,unitPrice);

@override
String toString() {
  return 'InvoiceLineView(amount: $amount, baseQuantity: $baseQuantity, baseUnit: $baseUnit, discountAmount: $discountAmount, discountPercent: $discountPercent, dispatchLineId: $dispatchLineId, id: $id, line: $line, productId: $productId, productName: $productName, quantity: $quantity, sku: $sku, taxAmount: $taxAmount, taxRate: $taxRate, totalAmount: $totalAmount, unit: $unit, unitFactor: $unitFactor, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class $InvoiceLineViewCopyWith<$Res>  {
  factory $InvoiceLineViewCopyWith(InvoiceLineView value, $Res Function(InvoiceLineView) _then) = _$InvoiceLineViewCopyWithImpl;
@useResult
$Res call({
 int? amount, String? baseQuantity, String? baseUnit, int? discountAmount, String? discountPercent, String? dispatchLineId, String? id, int? line, String? productId, String? productName, String? quantity, String? sku, int? taxAmount, String? taxRate, int? totalAmount, String? unit, String? unitFactor, int? unitPrice
});




}
/// @nodoc
class _$InvoiceLineViewCopyWithImpl<$Res>
    implements $InvoiceLineViewCopyWith<$Res> {
  _$InvoiceLineViewCopyWithImpl(this._self, this._then);

  final InvoiceLineView _self;
  final $Res Function(InvoiceLineView) _then;

/// Create a copy of InvoiceLineView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? baseQuantity = freezed,Object? baseUnit = freezed,Object? discountAmount = freezed,Object? discountPercent = freezed,Object? dispatchLineId = freezed,Object? id = freezed,Object? line = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? sku = freezed,Object? taxAmount = freezed,Object? taxRate = freezed,Object? totalAmount = freezed,Object? unit = freezed,Object? unitFactor = freezed,Object? unitPrice = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,discountPercent: freezed == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as String?,dispatchLineId: freezed == dispatchLineId ? _self.dispatchLineId : dispatchLineId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int?,taxRate: freezed == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as String?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvoiceLineView].
extension InvoiceLineViewPatterns on InvoiceLineView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceLineView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceLineView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceLineView value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceLineView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceLineView value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceLineView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? baseQuantity,  String? baseUnit,  int? discountAmount,  String? discountPercent,  String? dispatchLineId,  String? id,  int? line,  String? productId,  String? productName,  String? quantity,  String? sku,  int? taxAmount,  String? taxRate,  int? totalAmount,  String? unit,  String? unitFactor,  int? unitPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvoiceLineView() when $default != null:
return $default(_that.amount,_that.baseQuantity,_that.baseUnit,_that.discountAmount,_that.discountPercent,_that.dispatchLineId,_that.id,_that.line,_that.productId,_that.productName,_that.quantity,_that.sku,_that.taxAmount,_that.taxRate,_that.totalAmount,_that.unit,_that.unitFactor,_that.unitPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? baseQuantity,  String? baseUnit,  int? discountAmount,  String? discountPercent,  String? dispatchLineId,  String? id,  int? line,  String? productId,  String? productName,  String? quantity,  String? sku,  int? taxAmount,  String? taxRate,  int? totalAmount,  String? unit,  String? unitFactor,  int? unitPrice)  $default,) {final _that = this;
switch (_that) {
case _InvoiceLineView():
return $default(_that.amount,_that.baseQuantity,_that.baseUnit,_that.discountAmount,_that.discountPercent,_that.dispatchLineId,_that.id,_that.line,_that.productId,_that.productName,_that.quantity,_that.sku,_that.taxAmount,_that.taxRate,_that.totalAmount,_that.unit,_that.unitFactor,_that.unitPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? baseQuantity,  String? baseUnit,  int? discountAmount,  String? discountPercent,  String? dispatchLineId,  String? id,  int? line,  String? productId,  String? productName,  String? quantity,  String? sku,  int? taxAmount,  String? taxRate,  int? totalAmount,  String? unit,  String? unitFactor,  int? unitPrice)?  $default,) {final _that = this;
switch (_that) {
case _InvoiceLineView() when $default != null:
return $default(_that.amount,_that.baseQuantity,_that.baseUnit,_that.discountAmount,_that.discountPercent,_that.dispatchLineId,_that.id,_that.line,_that.productId,_that.productName,_that.quantity,_that.sku,_that.taxAmount,_that.taxRate,_that.totalAmount,_that.unit,_that.unitFactor,_that.unitPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvoiceLineView implements InvoiceLineView {
  const _InvoiceLineView({this.amount, this.baseQuantity, this.baseUnit, this.discountAmount, this.discountPercent, this.dispatchLineId, this.id, this.line, this.productId, this.productName, this.quantity, this.sku, this.taxAmount, this.taxRate, this.totalAmount, this.unit, this.unitFactor, this.unitPrice});
  factory _InvoiceLineView.fromJson(Map<String, dynamic> json) => _$InvoiceLineViewFromJson(json);

@override final  int? amount;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? baseQuantity;
@override final  String? baseUnit;
@override final  int? discountAmount;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? discountPercent;
/// the dispatch line it bills; <code>null</code> on an invoice entered by hand
@override final  String? dispatchLineId;
@override final  String? id;
@override final  int? line;
@override final  String? productId;
@override final  String? productName;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
@override final  String? sku;
@override final  int? taxAmount;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? taxRate;
@override final  int? totalAmount;
@override final  String? unit;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? unitFactor;
@override final  int? unitPrice;

/// Create a copy of InvoiceLineView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceLineViewCopyWith<_InvoiceLineView> get copyWith => __$InvoiceLineViewCopyWithImpl<_InvoiceLineView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceLineViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceLineView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.discountPercent, discountPercent) || other.discountPercent == discountPercent)&&(identical(other.dispatchLineId, dispatchLineId) || other.dispatchLineId == dispatchLineId)&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,baseQuantity,baseUnit,discountAmount,discountPercent,dispatchLineId,id,line,productId,productName,quantity,sku,taxAmount,taxRate,totalAmount,unit,unitFactor,unitPrice);

@override
String toString() {
  return 'InvoiceLineView(amount: $amount, baseQuantity: $baseQuantity, baseUnit: $baseUnit, discountAmount: $discountAmount, discountPercent: $discountPercent, dispatchLineId: $dispatchLineId, id: $id, line: $line, productId: $productId, productName: $productName, quantity: $quantity, sku: $sku, taxAmount: $taxAmount, taxRate: $taxRate, totalAmount: $totalAmount, unit: $unit, unitFactor: $unitFactor, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class _$InvoiceLineViewCopyWith<$Res> implements $InvoiceLineViewCopyWith<$Res> {
  factory _$InvoiceLineViewCopyWith(_InvoiceLineView value, $Res Function(_InvoiceLineView) _then) = __$InvoiceLineViewCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? baseQuantity, String? baseUnit, int? discountAmount, String? discountPercent, String? dispatchLineId, String? id, int? line, String? productId, String? productName, String? quantity, String? sku, int? taxAmount, String? taxRate, int? totalAmount, String? unit, String? unitFactor, int? unitPrice
});




}
/// @nodoc
class __$InvoiceLineViewCopyWithImpl<$Res>
    implements _$InvoiceLineViewCopyWith<$Res> {
  __$InvoiceLineViewCopyWithImpl(this._self, this._then);

  final _InvoiceLineView _self;
  final $Res Function(_InvoiceLineView) _then;

/// Create a copy of InvoiceLineView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? baseQuantity = freezed,Object? baseUnit = freezed,Object? discountAmount = freezed,Object? discountPercent = freezed,Object? dispatchLineId = freezed,Object? id = freezed,Object? line = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? sku = freezed,Object? taxAmount = freezed,Object? taxRate = freezed,Object? totalAmount = freezed,Object? unit = freezed,Object? unitFactor = freezed,Object? unitPrice = freezed,}) {
  return _then(_InvoiceLineView(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,discountPercent: freezed == discountPercent ? _self.discountPercent : discountPercent // ignore: cast_nullable_to_non_nullable
as String?,dispatchLineId: freezed == dispatchLineId ? _self.dispatchLineId : dispatchLineId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int?,taxRate: freezed == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as String?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
