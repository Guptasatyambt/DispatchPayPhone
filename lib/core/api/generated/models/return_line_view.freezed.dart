// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_line_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnLineView {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get baseQuantity; String? get baseUnit; List<ReturnLineBatchView>? get batches; String? get dispatchLineId; String? get id; int? get line; String? get productId; String? get productName;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get restockedQuantity; String? get sku; String? get unit;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get unitFactor; ReturnLineViewWriteOffReason? get writeOffReason;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get writtenOffQuantity;
/// Create a copy of ReturnLineView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnLineViewCopyWith<ReturnLineView> get copyWith => _$ReturnLineViewCopyWithImpl<ReturnLineView>(this as ReturnLineView, _$identity);

  /// Serializes this ReturnLineView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnLineView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&const DeepCollectionEquality().equals(other.batches, batches)&&(identical(other.dispatchLineId, dispatchLineId) || other.dispatchLineId == dispatchLineId)&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.restockedQuantity, restockedQuantity) || other.restockedQuantity == restockedQuantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor)&&(identical(other.writeOffReason, writeOffReason) || other.writeOffReason == writeOffReason)&&(identical(other.writtenOffQuantity, writtenOffQuantity) || other.writtenOffQuantity == writtenOffQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,baseUnit,const DeepCollectionEquality().hash(batches),dispatchLineId,id,line,productId,productName,quantity,restockedQuantity,sku,unit,unitFactor,writeOffReason,writtenOffQuantity);

@override
String toString() {
  return 'ReturnLineView(baseQuantity: $baseQuantity, baseUnit: $baseUnit, batches: $batches, dispatchLineId: $dispatchLineId, id: $id, line: $line, productId: $productId, productName: $productName, quantity: $quantity, restockedQuantity: $restockedQuantity, sku: $sku, unit: $unit, unitFactor: $unitFactor, writeOffReason: $writeOffReason, writtenOffQuantity: $writtenOffQuantity)';
}


}

/// @nodoc
abstract mixin class $ReturnLineViewCopyWith<$Res>  {
  factory $ReturnLineViewCopyWith(ReturnLineView value, $Res Function(ReturnLineView) _then) = _$ReturnLineViewCopyWithImpl;
@useResult
$Res call({
 String? baseQuantity, String? baseUnit, List<ReturnLineBatchView>? batches, String? dispatchLineId, String? id, int? line, String? productId, String? productName, String? quantity, String? restockedQuantity, String? sku, String? unit, String? unitFactor, ReturnLineViewWriteOffReason? writeOffReason, String? writtenOffQuantity
});




}
/// @nodoc
class _$ReturnLineViewCopyWithImpl<$Res>
    implements $ReturnLineViewCopyWith<$Res> {
  _$ReturnLineViewCopyWithImpl(this._self, this._then);

  final ReturnLineView _self;
  final $Res Function(ReturnLineView) _then;

/// Create a copy of ReturnLineView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseQuantity = freezed,Object? baseUnit = freezed,Object? batches = freezed,Object? dispatchLineId = freezed,Object? id = freezed,Object? line = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? restockedQuantity = freezed,Object? sku = freezed,Object? unit = freezed,Object? unitFactor = freezed,Object? writeOffReason = freezed,Object? writtenOffQuantity = freezed,}) {
  return _then(_self.copyWith(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batches: freezed == batches ? _self.batches : batches // ignore: cast_nullable_to_non_nullable
as List<ReturnLineBatchView>?,dispatchLineId: freezed == dispatchLineId ? _self.dispatchLineId : dispatchLineId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,restockedQuantity: freezed == restockedQuantity ? _self.restockedQuantity : restockedQuantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,writeOffReason: freezed == writeOffReason ? _self.writeOffReason : writeOffReason // ignore: cast_nullable_to_non_nullable
as ReturnLineViewWriteOffReason?,writtenOffQuantity: freezed == writtenOffQuantity ? _self.writtenOffQuantity : writtenOffQuantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnLineView].
extension ReturnLineViewPatterns on ReturnLineView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnLineView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnLineView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnLineView value)  $default,){
final _that = this;
switch (_that) {
case _ReturnLineView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnLineView value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnLineView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? baseQuantity,  String? baseUnit,  List<ReturnLineBatchView>? batches,  String? dispatchLineId,  String? id,  int? line,  String? productId,  String? productName,  String? quantity,  String? restockedQuantity,  String? sku,  String? unit,  String? unitFactor,  ReturnLineViewWriteOffReason? writeOffReason,  String? writtenOffQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnLineView() when $default != null:
return $default(_that.baseQuantity,_that.baseUnit,_that.batches,_that.dispatchLineId,_that.id,_that.line,_that.productId,_that.productName,_that.quantity,_that.restockedQuantity,_that.sku,_that.unit,_that.unitFactor,_that.writeOffReason,_that.writtenOffQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? baseQuantity,  String? baseUnit,  List<ReturnLineBatchView>? batches,  String? dispatchLineId,  String? id,  int? line,  String? productId,  String? productName,  String? quantity,  String? restockedQuantity,  String? sku,  String? unit,  String? unitFactor,  ReturnLineViewWriteOffReason? writeOffReason,  String? writtenOffQuantity)  $default,) {final _that = this;
switch (_that) {
case _ReturnLineView():
return $default(_that.baseQuantity,_that.baseUnit,_that.batches,_that.dispatchLineId,_that.id,_that.line,_that.productId,_that.productName,_that.quantity,_that.restockedQuantity,_that.sku,_that.unit,_that.unitFactor,_that.writeOffReason,_that.writtenOffQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? baseQuantity,  String? baseUnit,  List<ReturnLineBatchView>? batches,  String? dispatchLineId,  String? id,  int? line,  String? productId,  String? productName,  String? quantity,  String? restockedQuantity,  String? sku,  String? unit,  String? unitFactor,  ReturnLineViewWriteOffReason? writeOffReason,  String? writtenOffQuantity)?  $default,) {final _that = this;
switch (_that) {
case _ReturnLineView() when $default != null:
return $default(_that.baseQuantity,_that.baseUnit,_that.batches,_that.dispatchLineId,_that.id,_that.line,_that.productId,_that.productName,_that.quantity,_that.restockedQuantity,_that.sku,_that.unit,_that.unitFactor,_that.writeOffReason,_that.writtenOffQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnLineView implements ReturnLineView {
  const _ReturnLineView({this.baseQuantity, this.baseUnit, final  List<ReturnLineBatchView>? batches, this.dispatchLineId, this.id, this.line, this.productId, this.productName, this.quantity, this.restockedQuantity, this.sku, this.unit, this.unitFactor, this.writeOffReason, this.writtenOffQuantity}): _batches = batches;
  factory _ReturnLineView.fromJson(Map<String, dynamic> json) => _$ReturnLineViewFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? baseQuantity;
@override final  String? baseUnit;
 final  List<ReturnLineBatchView>? _batches;
@override List<ReturnLineBatchView>? get batches {
  final value = _batches;
  if (value == null) return null;
  if (_batches is EqualUnmodifiableListView) return _batches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? dispatchLineId;
@override final  String? id;
@override final  int? line;
@override final  String? productId;
@override final  String? productName;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? restockedQuantity;
@override final  String? sku;
@override final  String? unit;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? unitFactor;
@override final  ReturnLineViewWriteOffReason? writeOffReason;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? writtenOffQuantity;

/// Create a copy of ReturnLineView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnLineViewCopyWith<_ReturnLineView> get copyWith => __$ReturnLineViewCopyWithImpl<_ReturnLineView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnLineViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnLineView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&const DeepCollectionEquality().equals(other._batches, _batches)&&(identical(other.dispatchLineId, dispatchLineId) || other.dispatchLineId == dispatchLineId)&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.restockedQuantity, restockedQuantity) || other.restockedQuantity == restockedQuantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor)&&(identical(other.writeOffReason, writeOffReason) || other.writeOffReason == writeOffReason)&&(identical(other.writtenOffQuantity, writtenOffQuantity) || other.writtenOffQuantity == writtenOffQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,baseUnit,const DeepCollectionEquality().hash(_batches),dispatchLineId,id,line,productId,productName,quantity,restockedQuantity,sku,unit,unitFactor,writeOffReason,writtenOffQuantity);

@override
String toString() {
  return 'ReturnLineView(baseQuantity: $baseQuantity, baseUnit: $baseUnit, batches: $batches, dispatchLineId: $dispatchLineId, id: $id, line: $line, productId: $productId, productName: $productName, quantity: $quantity, restockedQuantity: $restockedQuantity, sku: $sku, unit: $unit, unitFactor: $unitFactor, writeOffReason: $writeOffReason, writtenOffQuantity: $writtenOffQuantity)';
}


}

/// @nodoc
abstract mixin class _$ReturnLineViewCopyWith<$Res> implements $ReturnLineViewCopyWith<$Res> {
  factory _$ReturnLineViewCopyWith(_ReturnLineView value, $Res Function(_ReturnLineView) _then) = __$ReturnLineViewCopyWithImpl;
@override @useResult
$Res call({
 String? baseQuantity, String? baseUnit, List<ReturnLineBatchView>? batches, String? dispatchLineId, String? id, int? line, String? productId, String? productName, String? quantity, String? restockedQuantity, String? sku, String? unit, String? unitFactor, ReturnLineViewWriteOffReason? writeOffReason, String? writtenOffQuantity
});




}
/// @nodoc
class __$ReturnLineViewCopyWithImpl<$Res>
    implements _$ReturnLineViewCopyWith<$Res> {
  __$ReturnLineViewCopyWithImpl(this._self, this._then);

  final _ReturnLineView _self;
  final $Res Function(_ReturnLineView) _then;

/// Create a copy of ReturnLineView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseQuantity = freezed,Object? baseUnit = freezed,Object? batches = freezed,Object? dispatchLineId = freezed,Object? id = freezed,Object? line = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? restockedQuantity = freezed,Object? sku = freezed,Object? unit = freezed,Object? unitFactor = freezed,Object? writeOffReason = freezed,Object? writtenOffQuantity = freezed,}) {
  return _then(_ReturnLineView(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batches: freezed == batches ? _self._batches : batches // ignore: cast_nullable_to_non_nullable
as List<ReturnLineBatchView>?,dispatchLineId: freezed == dispatchLineId ? _self.dispatchLineId : dispatchLineId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,restockedQuantity: freezed == restockedQuantity ? _self.restockedQuantity : restockedQuantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,writeOffReason: freezed == writeOffReason ? _self.writeOffReason : writeOffReason // ignore: cast_nullable_to_non_nullable
as ReturnLineViewWriteOffReason?,writtenOffQuantity: freezed == writtenOffQuantity ? _self.writtenOffQuantity : writtenOffQuantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
