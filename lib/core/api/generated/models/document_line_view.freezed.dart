// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_line_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DocumentLineView {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get balanceAfter;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get baseQuantity; String? get baseUnit;/// the batch moved; <code>null</code> for products that do not track batches
 BatchRef? get batch;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get batchBalanceAfter; int? get line; String? get movementId; String? get productId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity; String? get sku; String? get unit;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get unitFactor;
/// Create a copy of DocumentLineView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentLineViewCopyWith<DocumentLineView> get copyWith => _$DocumentLineViewCopyWithImpl<DocumentLineView>(this as DocumentLineView, _$identity);

  /// Serializes this DocumentLineView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentLineView&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batch, batch) || other.batch == batch)&&(identical(other.batchBalanceAfter, batchBalanceAfter) || other.batchBalanceAfter == batchBalanceAfter)&&(identical(other.line, line) || other.line == line)&&(identical(other.movementId, movementId) || other.movementId == movementId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,balanceAfter,baseQuantity,baseUnit,batch,batchBalanceAfter,line,movementId,productId,quantity,sku,unit,unitFactor);

@override
String toString() {
  return 'DocumentLineView(balanceAfter: $balanceAfter, baseQuantity: $baseQuantity, baseUnit: $baseUnit, batch: $batch, batchBalanceAfter: $batchBalanceAfter, line: $line, movementId: $movementId, productId: $productId, quantity: $quantity, sku: $sku, unit: $unit, unitFactor: $unitFactor)';
}


}

/// @nodoc
abstract mixin class $DocumentLineViewCopyWith<$Res>  {
  factory $DocumentLineViewCopyWith(DocumentLineView value, $Res Function(DocumentLineView) _then) = _$DocumentLineViewCopyWithImpl;
@useResult
$Res call({
 String? balanceAfter, String? baseQuantity, String? baseUnit, BatchRef? batch, String? batchBalanceAfter, int? line, String? movementId, String? productId, String? quantity, String? sku, String? unit, String? unitFactor
});


$BatchRefCopyWith<$Res>? get batch;

}
/// @nodoc
class _$DocumentLineViewCopyWithImpl<$Res>
    implements $DocumentLineViewCopyWith<$Res> {
  _$DocumentLineViewCopyWithImpl(this._self, this._then);

  final DocumentLineView _self;
  final $Res Function(DocumentLineView) _then;

/// Create a copy of DocumentLineView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? balanceAfter = freezed,Object? baseQuantity = freezed,Object? baseUnit = freezed,Object? batch = freezed,Object? batchBalanceAfter = freezed,Object? line = freezed,Object? movementId = freezed,Object? productId = freezed,Object? quantity = freezed,Object? sku = freezed,Object? unit = freezed,Object? unitFactor = freezed,}) {
  return _then(_self.copyWith(
balanceAfter: freezed == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as String?,baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batch: freezed == batch ? _self.batch : batch // ignore: cast_nullable_to_non_nullable
as BatchRef?,batchBalanceAfter: freezed == batchBalanceAfter ? _self.batchBalanceAfter : batchBalanceAfter // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,movementId: freezed == movementId ? _self.movementId : movementId // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of DocumentLineView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BatchRefCopyWith<$Res>? get batch {
    if (_self.batch == null) {
    return null;
  }

  return $BatchRefCopyWith<$Res>(_self.batch!, (value) {
    return _then(_self.copyWith(batch: value));
  });
}
}


/// Adds pattern-matching-related methods to [DocumentLineView].
extension DocumentLineViewPatterns on DocumentLineView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentLineView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentLineView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentLineView value)  $default,){
final _that = this;
switch (_that) {
case _DocumentLineView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentLineView value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentLineView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? balanceAfter,  String? baseQuantity,  String? baseUnit,  BatchRef? batch,  String? batchBalanceAfter,  int? line,  String? movementId,  String? productId,  String? quantity,  String? sku,  String? unit,  String? unitFactor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentLineView() when $default != null:
return $default(_that.balanceAfter,_that.baseQuantity,_that.baseUnit,_that.batch,_that.batchBalanceAfter,_that.line,_that.movementId,_that.productId,_that.quantity,_that.sku,_that.unit,_that.unitFactor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? balanceAfter,  String? baseQuantity,  String? baseUnit,  BatchRef? batch,  String? batchBalanceAfter,  int? line,  String? movementId,  String? productId,  String? quantity,  String? sku,  String? unit,  String? unitFactor)  $default,) {final _that = this;
switch (_that) {
case _DocumentLineView():
return $default(_that.balanceAfter,_that.baseQuantity,_that.baseUnit,_that.batch,_that.batchBalanceAfter,_that.line,_that.movementId,_that.productId,_that.quantity,_that.sku,_that.unit,_that.unitFactor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? balanceAfter,  String? baseQuantity,  String? baseUnit,  BatchRef? batch,  String? batchBalanceAfter,  int? line,  String? movementId,  String? productId,  String? quantity,  String? sku,  String? unit,  String? unitFactor)?  $default,) {final _that = this;
switch (_that) {
case _DocumentLineView() when $default != null:
return $default(_that.balanceAfter,_that.baseQuantity,_that.baseUnit,_that.batch,_that.batchBalanceAfter,_that.line,_that.movementId,_that.productId,_that.quantity,_that.sku,_that.unit,_that.unitFactor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DocumentLineView implements DocumentLineView {
  const _DocumentLineView({this.balanceAfter, this.baseQuantity, this.baseUnit, this.batch, this.batchBalanceAfter, this.line, this.movementId, this.productId, this.quantity, this.sku, this.unit, this.unitFactor});
  factory _DocumentLineView.fromJson(Map<String, dynamic> json) => _$DocumentLineViewFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? balanceAfter;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? baseQuantity;
@override final  String? baseUnit;
/// the batch moved; <code>null</code> for products that do not track batches
@override final  BatchRef? batch;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? batchBalanceAfter;
@override final  int? line;
@override final  String? movementId;
@override final  String? productId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
@override final  String? sku;
@override final  String? unit;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? unitFactor;

/// Create a copy of DocumentLineView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentLineViewCopyWith<_DocumentLineView> get copyWith => __$DocumentLineViewCopyWithImpl<_DocumentLineView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DocumentLineViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentLineView&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batch, batch) || other.batch == batch)&&(identical(other.batchBalanceAfter, batchBalanceAfter) || other.batchBalanceAfter == batchBalanceAfter)&&(identical(other.line, line) || other.line == line)&&(identical(other.movementId, movementId) || other.movementId == movementId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,balanceAfter,baseQuantity,baseUnit,batch,batchBalanceAfter,line,movementId,productId,quantity,sku,unit,unitFactor);

@override
String toString() {
  return 'DocumentLineView(balanceAfter: $balanceAfter, baseQuantity: $baseQuantity, baseUnit: $baseUnit, batch: $batch, batchBalanceAfter: $batchBalanceAfter, line: $line, movementId: $movementId, productId: $productId, quantity: $quantity, sku: $sku, unit: $unit, unitFactor: $unitFactor)';
}


}

/// @nodoc
abstract mixin class _$DocumentLineViewCopyWith<$Res> implements $DocumentLineViewCopyWith<$Res> {
  factory _$DocumentLineViewCopyWith(_DocumentLineView value, $Res Function(_DocumentLineView) _then) = __$DocumentLineViewCopyWithImpl;
@override @useResult
$Res call({
 String? balanceAfter, String? baseQuantity, String? baseUnit, BatchRef? batch, String? batchBalanceAfter, int? line, String? movementId, String? productId, String? quantity, String? sku, String? unit, String? unitFactor
});


@override $BatchRefCopyWith<$Res>? get batch;

}
/// @nodoc
class __$DocumentLineViewCopyWithImpl<$Res>
    implements _$DocumentLineViewCopyWith<$Res> {
  __$DocumentLineViewCopyWithImpl(this._self, this._then);

  final _DocumentLineView _self;
  final $Res Function(_DocumentLineView) _then;

/// Create a copy of DocumentLineView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? balanceAfter = freezed,Object? baseQuantity = freezed,Object? baseUnit = freezed,Object? batch = freezed,Object? batchBalanceAfter = freezed,Object? line = freezed,Object? movementId = freezed,Object? productId = freezed,Object? quantity = freezed,Object? sku = freezed,Object? unit = freezed,Object? unitFactor = freezed,}) {
  return _then(_DocumentLineView(
balanceAfter: freezed == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as String?,baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batch: freezed == batch ? _self.batch : batch // ignore: cast_nullable_to_non_nullable
as BatchRef?,batchBalanceAfter: freezed == batchBalanceAfter ? _self.batchBalanceAfter : batchBalanceAfter // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,movementId: freezed == movementId ? _self.movementId : movementId // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of DocumentLineView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BatchRefCopyWith<$Res>? get batch {
    if (_self.batch == null) {
    return null;
  }

  return $BatchRefCopyWith<$Res>(_self.batch!, (value) {
    return _then(_self.copyWith(batch: value));
  });
}
}

// dart format on
