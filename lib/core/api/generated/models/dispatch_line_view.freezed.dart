// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_line_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchLineView {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get baseQuantity; String? get baseUnit;/// the batches of a batch-tracked product's line; on a draft line without.
///                             chosen batches, those confirmation would take now (<code>picked</code> false).
 List<LineBatchView>? get batches; String? get id; int? get line; String? get orderLineId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get outstandingQuantity; String? get productId; String? get productName;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get returnedQuantity;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get reversedQuantity; String? get sku; String? get unit;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get unitFactor;
/// Create a copy of DispatchLineView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchLineViewCopyWith<DispatchLineView> get copyWith => _$DispatchLineViewCopyWithImpl<DispatchLineView>(this as DispatchLineView, _$identity);

  /// Serializes this DispatchLineView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchLineView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&const DeepCollectionEquality().equals(other.batches, batches)&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.orderLineId, orderLineId) || other.orderLineId == orderLineId)&&(identical(other.outstandingQuantity, outstandingQuantity) || other.outstandingQuantity == outstandingQuantity)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.returnedQuantity, returnedQuantity) || other.returnedQuantity == returnedQuantity)&&(identical(other.reversedQuantity, reversedQuantity) || other.reversedQuantity == reversedQuantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,baseUnit,const DeepCollectionEquality().hash(batches),id,line,orderLineId,outstandingQuantity,productId,productName,quantity,returnedQuantity,reversedQuantity,sku,unit,unitFactor);

@override
String toString() {
  return 'DispatchLineView(baseQuantity: $baseQuantity, baseUnit: $baseUnit, batches: $batches, id: $id, line: $line, orderLineId: $orderLineId, outstandingQuantity: $outstandingQuantity, productId: $productId, productName: $productName, quantity: $quantity, returnedQuantity: $returnedQuantity, reversedQuantity: $reversedQuantity, sku: $sku, unit: $unit, unitFactor: $unitFactor)';
}


}

/// @nodoc
abstract mixin class $DispatchLineViewCopyWith<$Res>  {
  factory $DispatchLineViewCopyWith(DispatchLineView value, $Res Function(DispatchLineView) _then) = _$DispatchLineViewCopyWithImpl;
@useResult
$Res call({
 String? baseQuantity, String? baseUnit, List<LineBatchView>? batches, String? id, int? line, String? orderLineId, String? outstandingQuantity, String? productId, String? productName, String? quantity, String? returnedQuantity, String? reversedQuantity, String? sku, String? unit, String? unitFactor
});




}
/// @nodoc
class _$DispatchLineViewCopyWithImpl<$Res>
    implements $DispatchLineViewCopyWith<$Res> {
  _$DispatchLineViewCopyWithImpl(this._self, this._then);

  final DispatchLineView _self;
  final $Res Function(DispatchLineView) _then;

/// Create a copy of DispatchLineView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseQuantity = freezed,Object? baseUnit = freezed,Object? batches = freezed,Object? id = freezed,Object? line = freezed,Object? orderLineId = freezed,Object? outstandingQuantity = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? returnedQuantity = freezed,Object? reversedQuantity = freezed,Object? sku = freezed,Object? unit = freezed,Object? unitFactor = freezed,}) {
  return _then(_self.copyWith(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batches: freezed == batches ? _self.batches : batches // ignore: cast_nullable_to_non_nullable
as List<LineBatchView>?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,orderLineId: freezed == orderLineId ? _self.orderLineId : orderLineId // ignore: cast_nullable_to_non_nullable
as String?,outstandingQuantity: freezed == outstandingQuantity ? _self.outstandingQuantity : outstandingQuantity // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,returnedQuantity: freezed == returnedQuantity ? _self.returnedQuantity : returnedQuantity // ignore: cast_nullable_to_non_nullable
as String?,reversedQuantity: freezed == reversedQuantity ? _self.reversedQuantity : reversedQuantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DispatchLineView].
extension DispatchLineViewPatterns on DispatchLineView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchLineView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchLineView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchLineView value)  $default,){
final _that = this;
switch (_that) {
case _DispatchLineView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchLineView value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchLineView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? baseQuantity,  String? baseUnit,  List<LineBatchView>? batches,  String? id,  int? line,  String? orderLineId,  String? outstandingQuantity,  String? productId,  String? productName,  String? quantity,  String? returnedQuantity,  String? reversedQuantity,  String? sku,  String? unit,  String? unitFactor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchLineView() when $default != null:
return $default(_that.baseQuantity,_that.baseUnit,_that.batches,_that.id,_that.line,_that.orderLineId,_that.outstandingQuantity,_that.productId,_that.productName,_that.quantity,_that.returnedQuantity,_that.reversedQuantity,_that.sku,_that.unit,_that.unitFactor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? baseQuantity,  String? baseUnit,  List<LineBatchView>? batches,  String? id,  int? line,  String? orderLineId,  String? outstandingQuantity,  String? productId,  String? productName,  String? quantity,  String? returnedQuantity,  String? reversedQuantity,  String? sku,  String? unit,  String? unitFactor)  $default,) {final _that = this;
switch (_that) {
case _DispatchLineView():
return $default(_that.baseQuantity,_that.baseUnit,_that.batches,_that.id,_that.line,_that.orderLineId,_that.outstandingQuantity,_that.productId,_that.productName,_that.quantity,_that.returnedQuantity,_that.reversedQuantity,_that.sku,_that.unit,_that.unitFactor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? baseQuantity,  String? baseUnit,  List<LineBatchView>? batches,  String? id,  int? line,  String? orderLineId,  String? outstandingQuantity,  String? productId,  String? productName,  String? quantity,  String? returnedQuantity,  String? reversedQuantity,  String? sku,  String? unit,  String? unitFactor)?  $default,) {final _that = this;
switch (_that) {
case _DispatchLineView() when $default != null:
return $default(_that.baseQuantity,_that.baseUnit,_that.batches,_that.id,_that.line,_that.orderLineId,_that.outstandingQuantity,_that.productId,_that.productName,_that.quantity,_that.returnedQuantity,_that.reversedQuantity,_that.sku,_that.unit,_that.unitFactor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchLineView implements DispatchLineView {
  const _DispatchLineView({this.baseQuantity, this.baseUnit, final  List<LineBatchView>? batches, this.id, this.line, this.orderLineId, this.outstandingQuantity, this.productId, this.productName, this.quantity, this.returnedQuantity, this.reversedQuantity, this.sku, this.unit, this.unitFactor}): _batches = batches;
  factory _DispatchLineView.fromJson(Map<String, dynamic> json) => _$DispatchLineViewFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? baseQuantity;
@override final  String? baseUnit;
/// the batches of a batch-tracked product's line; on a draft line without.
///                             chosen batches, those confirmation would take now (<code>picked</code> false).
 final  List<LineBatchView>? _batches;
/// the batches of a batch-tracked product's line; on a draft line without.
///                             chosen batches, those confirmation would take now (<code>picked</code> false).
@override List<LineBatchView>? get batches {
  final value = _batches;
  if (value == null) return null;
  if (_batches is EqualUnmodifiableListView) return _batches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? id;
@override final  int? line;
@override final  String? orderLineId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? outstandingQuantity;
@override final  String? productId;
@override final  String? productName;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? returnedQuantity;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? reversedQuantity;
@override final  String? sku;
@override final  String? unit;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? unitFactor;

/// Create a copy of DispatchLineView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchLineViewCopyWith<_DispatchLineView> get copyWith => __$DispatchLineViewCopyWithImpl<_DispatchLineView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchLineViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchLineView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&const DeepCollectionEquality().equals(other._batches, _batches)&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.orderLineId, orderLineId) || other.orderLineId == orderLineId)&&(identical(other.outstandingQuantity, outstandingQuantity) || other.outstandingQuantity == outstandingQuantity)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.returnedQuantity, returnedQuantity) || other.returnedQuantity == returnedQuantity)&&(identical(other.reversedQuantity, reversedQuantity) || other.reversedQuantity == reversedQuantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,baseUnit,const DeepCollectionEquality().hash(_batches),id,line,orderLineId,outstandingQuantity,productId,productName,quantity,returnedQuantity,reversedQuantity,sku,unit,unitFactor);

@override
String toString() {
  return 'DispatchLineView(baseQuantity: $baseQuantity, baseUnit: $baseUnit, batches: $batches, id: $id, line: $line, orderLineId: $orderLineId, outstandingQuantity: $outstandingQuantity, productId: $productId, productName: $productName, quantity: $quantity, returnedQuantity: $returnedQuantity, reversedQuantity: $reversedQuantity, sku: $sku, unit: $unit, unitFactor: $unitFactor)';
}


}

/// @nodoc
abstract mixin class _$DispatchLineViewCopyWith<$Res> implements $DispatchLineViewCopyWith<$Res> {
  factory _$DispatchLineViewCopyWith(_DispatchLineView value, $Res Function(_DispatchLineView) _then) = __$DispatchLineViewCopyWithImpl;
@override @useResult
$Res call({
 String? baseQuantity, String? baseUnit, List<LineBatchView>? batches, String? id, int? line, String? orderLineId, String? outstandingQuantity, String? productId, String? productName, String? quantity, String? returnedQuantity, String? reversedQuantity, String? sku, String? unit, String? unitFactor
});




}
/// @nodoc
class __$DispatchLineViewCopyWithImpl<$Res>
    implements _$DispatchLineViewCopyWith<$Res> {
  __$DispatchLineViewCopyWithImpl(this._self, this._then);

  final _DispatchLineView _self;
  final $Res Function(_DispatchLineView) _then;

/// Create a copy of DispatchLineView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseQuantity = freezed,Object? baseUnit = freezed,Object? batches = freezed,Object? id = freezed,Object? line = freezed,Object? orderLineId = freezed,Object? outstandingQuantity = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? returnedQuantity = freezed,Object? reversedQuantity = freezed,Object? sku = freezed,Object? unit = freezed,Object? unitFactor = freezed,}) {
  return _then(_DispatchLineView(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batches: freezed == batches ? _self._batches : batches // ignore: cast_nullable_to_non_nullable
as List<LineBatchView>?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,orderLineId: freezed == orderLineId ? _self.orderLineId : orderLineId // ignore: cast_nullable_to_non_nullable
as String?,outstandingQuantity: freezed == outstandingQuantity ? _self.outstandingQuantity : outstandingQuantity // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,returnedQuantity: freezed == returnedQuantity ? _self.returnedQuantity : returnedQuantity // ignore: cast_nullable_to_non_nullable
as String?,reversedQuantity: freezed == reversedQuantity ? _self.reversedQuantity : reversedQuantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
