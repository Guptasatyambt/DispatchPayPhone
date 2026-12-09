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

 List<ProductAliasView>? get aliases; String? get baseUnit; String? get brand; List<ConversionView>? get conversions; DateTime? get createdAt; String? get id; String? get name; String? get packSize;/// selling price of one base unit in paise; <code>null</code> when not set
 int? get price; String? get sku; String? get status; DateTime? get updatedAt; int? get version;
/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailCopyWith<ProductDetail> get copyWith => _$ProductDetailCopyWithImpl<ProductDetail>(this as ProductDetail, _$identity);

  /// Serializes this ProductDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetail&&const DeepCollectionEquality().equals(other.aliases, aliases)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.brand, brand) || other.brand == brand)&&const DeepCollectionEquality().equals(other.conversions, conversions)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.packSize, packSize) || other.packSize == packSize)&&(identical(other.price, price) || other.price == price)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(aliases),baseUnit,brand,const DeepCollectionEquality().hash(conversions),createdAt,id,name,packSize,price,sku,status,updatedAt,version);

@override
String toString() {
  return 'ProductDetail(aliases: $aliases, baseUnit: $baseUnit, brand: $brand, conversions: $conversions, createdAt: $createdAt, id: $id, name: $name, packSize: $packSize, price: $price, sku: $sku, status: $status, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class $ProductDetailCopyWith<$Res>  {
  factory $ProductDetailCopyWith(ProductDetail value, $Res Function(ProductDetail) _then) = _$ProductDetailCopyWithImpl;
@useResult
$Res call({
 List<ProductAliasView>? aliases, String? baseUnit, String? brand, List<ConversionView>? conversions, DateTime? createdAt, String? id, String? name, String? packSize, int? price, String? sku, String? status, DateTime? updatedAt, int? version
});




}
/// @nodoc
class _$ProductDetailCopyWithImpl<$Res>
    implements $ProductDetailCopyWith<$Res> {
  _$ProductDetailCopyWithImpl(this._self, this._then);

  final ProductDetail _self;
  final $Res Function(ProductDetail) _then;

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aliases = freezed,Object? baseUnit = freezed,Object? brand = freezed,Object? conversions = freezed,Object? createdAt = freezed,Object? id = freezed,Object? name = freezed,Object? packSize = freezed,Object? price = freezed,Object? sku = freezed,Object? status = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
aliases: freezed == aliases ? _self.aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<ProductAliasView>?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,conversions: freezed == conversions ? _self.conversions : conversions // ignore: cast_nullable_to_non_nullable
as List<ConversionView>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,packSize: freezed == packSize ? _self.packSize : packSize // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductAliasView>? aliases,  String? baseUnit,  String? brand,  List<ConversionView>? conversions,  DateTime? createdAt,  String? id,  String? name,  String? packSize,  int? price,  String? sku,  String? status,  DateTime? updatedAt,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetail() when $default != null:
return $default(_that.aliases,_that.baseUnit,_that.brand,_that.conversions,_that.createdAt,_that.id,_that.name,_that.packSize,_that.price,_that.sku,_that.status,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductAliasView>? aliases,  String? baseUnit,  String? brand,  List<ConversionView>? conversions,  DateTime? createdAt,  String? id,  String? name,  String? packSize,  int? price,  String? sku,  String? status,  DateTime? updatedAt,  int? version)  $default,) {final _that = this;
switch (_that) {
case _ProductDetail():
return $default(_that.aliases,_that.baseUnit,_that.brand,_that.conversions,_that.createdAt,_that.id,_that.name,_that.packSize,_that.price,_that.sku,_that.status,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductAliasView>? aliases,  String? baseUnit,  String? brand,  List<ConversionView>? conversions,  DateTime? createdAt,  String? id,  String? name,  String? packSize,  int? price,  String? sku,  String? status,  DateTime? updatedAt,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetail() when $default != null:
return $default(_that.aliases,_that.baseUnit,_that.brand,_that.conversions,_that.createdAt,_that.id,_that.name,_that.packSize,_that.price,_that.sku,_that.status,_that.updatedAt,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDetail implements ProductDetail {
  const _ProductDetail({final  List<ProductAliasView>? aliases, this.baseUnit, this.brand, final  List<ConversionView>? conversions, this.createdAt, this.id, this.name, this.packSize, this.price, this.sku, this.status, this.updatedAt, this.version}): _aliases = aliases,_conversions = conversions;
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
@override final  String? brand;
 final  List<ConversionView>? _conversions;
@override List<ConversionView>? get conversions {
  final value = _conversions;
  if (value == null) return null;
  if (_conversions is EqualUnmodifiableListView) return _conversions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetail&&const DeepCollectionEquality().equals(other._aliases, _aliases)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.brand, brand) || other.brand == brand)&&const DeepCollectionEquality().equals(other._conversions, _conversions)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.packSize, packSize) || other.packSize == packSize)&&(identical(other.price, price) || other.price == price)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_aliases),baseUnit,brand,const DeepCollectionEquality().hash(_conversions),createdAt,id,name,packSize,price,sku,status,updatedAt,version);

@override
String toString() {
  return 'ProductDetail(aliases: $aliases, baseUnit: $baseUnit, brand: $brand, conversions: $conversions, createdAt: $createdAt, id: $id, name: $name, packSize: $packSize, price: $price, sku: $sku, status: $status, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailCopyWith<$Res> implements $ProductDetailCopyWith<$Res> {
  factory _$ProductDetailCopyWith(_ProductDetail value, $Res Function(_ProductDetail) _then) = __$ProductDetailCopyWithImpl;
@override @useResult
$Res call({
 List<ProductAliasView>? aliases, String? baseUnit, String? brand, List<ConversionView>? conversions, DateTime? createdAt, String? id, String? name, String? packSize, int? price, String? sku, String? status, DateTime? updatedAt, int? version
});




}
/// @nodoc
class __$ProductDetailCopyWithImpl<$Res>
    implements _$ProductDetailCopyWith<$Res> {
  __$ProductDetailCopyWithImpl(this._self, this._then);

  final _ProductDetail _self;
  final $Res Function(_ProductDetail) _then;

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aliases = freezed,Object? baseUnit = freezed,Object? brand = freezed,Object? conversions = freezed,Object? createdAt = freezed,Object? id = freezed,Object? name = freezed,Object? packSize = freezed,Object? price = freezed,Object? sku = freezed,Object? status = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_ProductDetail(
aliases: freezed == aliases ? _self._aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<ProductAliasView>?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,conversions: freezed == conversions ? _self._conversions : conversions // ignore: cast_nullable_to_non_nullable
as List<ConversionView>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,packSize: freezed == packSize ? _self.packSize : packSize // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
