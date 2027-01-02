// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductDetail {

 List<ProductAliasView>? get aliases; String? get baseUnit;/// whether the product's stock is held in batches with manufacture and expiry dates
 bool? get batchTracked; String? get brand; List<ConversionView>? get conversions;/// <code>null</code> unless the caller holds {@link Permission#PRODUCT_COST_READ Permission#PRODUCT_COST_READ}
 ProductCost? get cost; DateTime? get createdAt; String? get id; String? get name; String? get packSize;/// selling price of one base unit in paise; <code>null</code> when not set
 int? get price; String? get sku; String? get status; DateTime? get updatedAt; int? get version;/// shown only to callers who can see the cost
 List<ProductWarning>? get warnings;
/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailCopyWith<ProductDetail> get copyWith => _$ProductDetailCopyWithImpl<ProductDetail>(this as ProductDetail, _$identity);

  /// Serializes this ProductDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetail&&const DeepCollectionEquality().equals(other.aliases, aliases)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batchTracked, batchTracked) || other.batchTracked == batchTracked)&&(identical(other.brand, brand) || other.brand == brand)&&const DeepCollectionEquality().equals(other.conversions, conversions)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.packSize, packSize) || other.packSize == packSize)&&(identical(other.price, price) || other.price == price)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.warnings, warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(aliases),baseUnit,batchTracked,brand,const DeepCollectionEquality().hash(conversions),cost,createdAt,id,name,packSize,price,sku,status,updatedAt,version,const DeepCollectionEquality().hash(warnings));

@override
String toString() {
  return 'ProductDetail(aliases: $aliases, baseUnit: $baseUnit, batchTracked: $batchTracked, brand: $brand, conversions: $conversions, cost: $cost, createdAt: $createdAt, id: $id, name: $name, packSize: $packSize, price: $price, sku: $sku, status: $status, updatedAt: $updatedAt, version: $version, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class $ProductDetailCopyWith<$Res>  {
  factory $ProductDetailCopyWith(ProductDetail value, $Res Function(ProductDetail) _then) = _$ProductDetailCopyWithImpl;
@useResult
$Res call({
 List<ProductAliasView>? aliases, String? baseUnit, bool? batchTracked, String? brand, List<ConversionView>? conversions, ProductCost? cost, DateTime? createdAt, String? id, String? name, String? packSize, int? price, String? sku, String? status, DateTime? updatedAt, int? version, List<ProductWarning>? warnings
});


$ProductCostCopyWith<$Res>? get cost;

}
/// @nodoc
class _$ProductDetailCopyWithImpl<$Res>
    implements $ProductDetailCopyWith<$Res> {
  _$ProductDetailCopyWithImpl(this._self, this._then);

  final ProductDetail _self;
  final $Res Function(ProductDetail) _then;

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aliases = freezed,Object? baseUnit = freezed,Object? batchTracked = freezed,Object? brand = freezed,Object? conversions = freezed,Object? cost = freezed,Object? createdAt = freezed,Object? id = freezed,Object? name = freezed,Object? packSize = freezed,Object? price = freezed,Object? sku = freezed,Object? status = freezed,Object? updatedAt = freezed,Object? version = freezed,Object? warnings = freezed,}) {
  return _then(_self.copyWith(
aliases: freezed == aliases ? _self.aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<ProductAliasView>?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batchTracked: freezed == batchTracked ? _self.batchTracked : batchTracked // ignore: cast_nullable_to_non_nullable
as bool?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,conversions: freezed == conversions ? _self.conversions : conversions // ignore: cast_nullable_to_non_nullable
as List<ConversionView>?,cost: freezed == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as ProductCost?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,packSize: freezed == packSize ? _self.packSize : packSize // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,warnings: freezed == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<ProductWarning>?,
  ));
}
/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCostCopyWith<$Res>? get cost {
    if (_self.cost == null) {
    return null;
  }

  return $ProductCostCopyWith<$Res>(_self.cost!, (value) {
    return _then(_self.copyWith(cost: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductDetail].
extension ProductDetailPatterns on ProductDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetail value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductAliasView>? aliases,  String? baseUnit,  bool? batchTracked,  String? brand,  List<ConversionView>? conversions,  ProductCost? cost,  DateTime? createdAt,  String? id,  String? name,  String? packSize,  int? price,  String? sku,  String? status,  DateTime? updatedAt,  int? version,  List<ProductWarning>? warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetail() when $default != null:
return $default(_that.aliases,_that.baseUnit,_that.batchTracked,_that.brand,_that.conversions,_that.cost,_that.createdAt,_that.id,_that.name,_that.packSize,_that.price,_that.sku,_that.status,_that.updatedAt,_that.version,_that.warnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductAliasView>? aliases,  String? baseUnit,  bool? batchTracked,  String? brand,  List<ConversionView>? conversions,  ProductCost? cost,  DateTime? createdAt,  String? id,  String? name,  String? packSize,  int? price,  String? sku,  String? status,  DateTime? updatedAt,  int? version,  List<ProductWarning>? warnings)  $default,) {final _that = this;
switch (_that) {
case _ProductDetail():
return $default(_that.aliases,_that.baseUnit,_that.batchTracked,_that.brand,_that.conversions,_that.cost,_that.createdAt,_that.id,_that.name,_that.packSize,_that.price,_that.sku,_that.status,_that.updatedAt,_that.version,_that.warnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductAliasView>? aliases,  String? baseUnit,  bool? batchTracked,  String? brand,  List<ConversionView>? conversions,  ProductCost? cost,  DateTime? createdAt,  String? id,  String? name,  String? packSize,  int? price,  String? sku,  String? status,  DateTime? updatedAt,  int? version,  List<ProductWarning>? warnings)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetail() when $default != null:
return $default(_that.aliases,_that.baseUnit,_that.batchTracked,_that.brand,_that.conversions,_that.cost,_that.createdAt,_that.id,_that.name,_that.packSize,_that.price,_that.sku,_that.status,_that.updatedAt,_that.version,_that.warnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDetail implements ProductDetail {
  const _ProductDetail({final  List<ProductAliasView>? aliases, this.baseUnit, this.batchTracked, this.brand, final  List<ConversionView>? conversions, this.cost, this.createdAt, this.id, this.name, this.packSize, this.price, this.sku, this.status, this.updatedAt, this.version, final  List<ProductWarning>? warnings}): _aliases = aliases,_conversions = conversions,_warnings = warnings;
  factory _ProductDetail.fromJson(Map<String, dynamic> json) => _$ProductDetailFromJson(json);

 final  List<ProductAliasView>? _aliases;
@override List<ProductAliasView>? get aliases {
  final value = _aliases;
  if (value == null) return null;
  if (_aliases is EqualUnmodifiableListView) return _aliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? baseUnit;
/// whether the product's stock is held in batches with manufacture and expiry dates
@override final  bool? batchTracked;
@override final  String? brand;
 final  List<ConversionView>? _conversions;
@override List<ConversionView>? get conversions {
  final value = _conversions;
  if (value == null) return null;
  if (_conversions is EqualUnmodifiableListView) return _conversions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// <code>null</code> unless the caller holds {@link Permission#PRODUCT_COST_READ Permission#PRODUCT_COST_READ}
@override final  ProductCost? cost;
@override final  DateTime? createdAt;
@override final  String? id;
@override final  String? name;
@override final  String? packSize;
/// selling price of one base unit in paise; <code>null</code> when not set
@override final  int? price;
@override final  String? sku;
@override final  String? status;
@override final  DateTime? updatedAt;
@override final  int? version;
/// shown only to callers who can see the cost
 final  List<ProductWarning>? _warnings;
/// shown only to callers who can see the cost
@override List<ProductWarning>? get warnings {
  final value = _warnings;
  if (value == null) return null;
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailCopyWith<_ProductDetail> get copyWith => __$ProductDetailCopyWithImpl<_ProductDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetail&&const DeepCollectionEquality().equals(other._aliases, _aliases)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batchTracked, batchTracked) || other.batchTracked == batchTracked)&&(identical(other.brand, brand) || other.brand == brand)&&const DeepCollectionEquality().equals(other._conversions, _conversions)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.packSize, packSize) || other.packSize == packSize)&&(identical(other.price, price) || other.price == price)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other._warnings, _warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_aliases),baseUnit,batchTracked,brand,const DeepCollectionEquality().hash(_conversions),cost,createdAt,id,name,packSize,price,sku,status,updatedAt,version,const DeepCollectionEquality().hash(_warnings));

@override
String toString() {
  return 'ProductDetail(aliases: $aliases, baseUnit: $baseUnit, batchTracked: $batchTracked, brand: $brand, conversions: $conversions, cost: $cost, createdAt: $createdAt, id: $id, name: $name, packSize: $packSize, price: $price, sku: $sku, status: $status, updatedAt: $updatedAt, version: $version, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailCopyWith<$Res> implements $ProductDetailCopyWith<$Res> {
  factory _$ProductDetailCopyWith(_ProductDetail value, $Res Function(_ProductDetail) _then) = __$ProductDetailCopyWithImpl;
@override @useResult
$Res call({
 List<ProductAliasView>? aliases, String? baseUnit, bool? batchTracked, String? brand, List<ConversionView>? conversions, ProductCost? cost, DateTime? createdAt, String? id, String? name, String? packSize, int? price, String? sku, String? status, DateTime? updatedAt, int? version, List<ProductWarning>? warnings
});


@override $ProductCostCopyWith<$Res>? get cost;

}
/// @nodoc
class __$ProductDetailCopyWithImpl<$Res>
    implements _$ProductDetailCopyWith<$Res> {
  __$ProductDetailCopyWithImpl(this._self, this._then);

  final _ProductDetail _self;
  final $Res Function(_ProductDetail) _then;

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aliases = freezed,Object? baseUnit = freezed,Object? batchTracked = freezed,Object? brand = freezed,Object? conversions = freezed,Object? cost = freezed,Object? createdAt = freezed,Object? id = freezed,Object? name = freezed,Object? packSize = freezed,Object? price = freezed,Object? sku = freezed,Object? status = freezed,Object? updatedAt = freezed,Object? version = freezed,Object? warnings = freezed,}) {
  return _then(_ProductDetail(
aliases: freezed == aliases ? _self._aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<ProductAliasView>?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batchTracked: freezed == batchTracked ? _self.batchTracked : batchTracked // ignore: cast_nullable_to_non_nullable
as bool?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,conversions: freezed == conversions ? _self._conversions : conversions // ignore: cast_nullable_to_non_nullable
as List<ConversionView>?,cost: freezed == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as ProductCost?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,packSize: freezed == packSize ? _self.packSize : packSize // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,warnings: freezed == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<ProductWarning>?,
  ));
}

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCostCopyWith<$Res>? get cost {
    if (_self.cost == null) {
    return null;
  }

  return $ProductCostCopyWith<$Res>(_self.cost!, (value) {
    return _then(_self.copyWith(cost: value));
  });
}
}

// dart format on
