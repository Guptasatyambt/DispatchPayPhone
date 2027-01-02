// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductSummary {

 String? get baseUnit; bool? get batchTracked; String? get brand; String? get id; List<String>? get matchedAliases; String? get name; String? get packSize; int? get price; String? get sku; String? get status;
/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSummaryCopyWith<ProductSummary> get copyWith => _$ProductSummaryCopyWithImpl<ProductSummary>(this as ProductSummary, _$identity);

  /// Serializes this ProductSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSummary&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batchTracked, batchTracked) || other.batchTracked == batchTracked)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.matchedAliases, matchedAliases)&&(identical(other.name, name) || other.name == name)&&(identical(other.packSize, packSize) || other.packSize == packSize)&&(identical(other.price, price) || other.price == price)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseUnit,batchTracked,brand,id,const DeepCollectionEquality().hash(matchedAliases),name,packSize,price,sku,status);

@override
String toString() {
  return 'ProductSummary(baseUnit: $baseUnit, batchTracked: $batchTracked, brand: $brand, id: $id, matchedAliases: $matchedAliases, name: $name, packSize: $packSize, price: $price, sku: $sku, status: $status)';
}


}

/// @nodoc
abstract mixin class $ProductSummaryCopyWith<$Res>  {
  factory $ProductSummaryCopyWith(ProductSummary value, $Res Function(ProductSummary) _then) = _$ProductSummaryCopyWithImpl;
@useResult
$Res call({
 String? baseUnit, bool? batchTracked, String? brand, String? id, List<String>? matchedAliases, String? name, String? packSize, int? price, String? sku, String? status
});




}
/// @nodoc
class _$ProductSummaryCopyWithImpl<$Res>
    implements $ProductSummaryCopyWith<$Res> {
  _$ProductSummaryCopyWithImpl(this._self, this._then);

  final ProductSummary _self;
  final $Res Function(ProductSummary) _then;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseUnit = freezed,Object? batchTracked = freezed,Object? brand = freezed,Object? id = freezed,Object? matchedAliases = freezed,Object? name = freezed,Object? packSize = freezed,Object? price = freezed,Object? sku = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batchTracked: freezed == batchTracked ? _self.batchTracked : batchTracked // ignore: cast_nullable_to_non_nullable
as bool?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,matchedAliases: freezed == matchedAliases ? _self.matchedAliases : matchedAliases // ignore: cast_nullable_to_non_nullable
as List<String>?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,packSize: freezed == packSize ? _self.packSize : packSize // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductSummary].
extension ProductSummaryPatterns on ProductSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSummary value)  $default,){
final _that = this;
switch (_that) {
case _ProductSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? baseUnit,  bool? batchTracked,  String? brand,  String? id,  List<String>? matchedAliases,  String? name,  String? packSize,  int? price,  String? sku,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
return $default(_that.baseUnit,_that.batchTracked,_that.brand,_that.id,_that.matchedAliases,_that.name,_that.packSize,_that.price,_that.sku,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? baseUnit,  bool? batchTracked,  String? brand,  String? id,  List<String>? matchedAliases,  String? name,  String? packSize,  int? price,  String? sku,  String? status)  $default,) {final _that = this;
switch (_that) {
case _ProductSummary():
return $default(_that.baseUnit,_that.batchTracked,_that.brand,_that.id,_that.matchedAliases,_that.name,_that.packSize,_that.price,_that.sku,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? baseUnit,  bool? batchTracked,  String? brand,  String? id,  List<String>? matchedAliases,  String? name,  String? packSize,  int? price,  String? sku,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
return $default(_that.baseUnit,_that.batchTracked,_that.brand,_that.id,_that.matchedAliases,_that.name,_that.packSize,_that.price,_that.sku,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSummary implements ProductSummary {
  const _ProductSummary({this.baseUnit, this.batchTracked, this.brand, this.id, final  List<String>? matchedAliases, this.name, this.packSize, this.price, this.sku, this.status}): _matchedAliases = matchedAliases;
  factory _ProductSummary.fromJson(Map<String, dynamic> json) => _$ProductSummaryFromJson(json);

@override final  String? baseUnit;
@override final  bool? batchTracked;
@override final  String? brand;
@override final  String? id;
 final  List<String>? _matchedAliases;
@override List<String>? get matchedAliases {
  final value = _matchedAliases;
  if (value == null) return null;
  if (_matchedAliases is EqualUnmodifiableListView) return _matchedAliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? name;
@override final  String? packSize;
@override final  int? price;
@override final  String? sku;
@override final  String? status;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSummaryCopyWith<_ProductSummary> get copyWith => __$ProductSummaryCopyWithImpl<_ProductSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSummary&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batchTracked, batchTracked) || other.batchTracked == batchTracked)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._matchedAliases, _matchedAliases)&&(identical(other.name, name) || other.name == name)&&(identical(other.packSize, packSize) || other.packSize == packSize)&&(identical(other.price, price) || other.price == price)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseUnit,batchTracked,brand,id,const DeepCollectionEquality().hash(_matchedAliases),name,packSize,price,sku,status);

@override
String toString() {
  return 'ProductSummary(baseUnit: $baseUnit, batchTracked: $batchTracked, brand: $brand, id: $id, matchedAliases: $matchedAliases, name: $name, packSize: $packSize, price: $price, sku: $sku, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ProductSummaryCopyWith<$Res> implements $ProductSummaryCopyWith<$Res> {
  factory _$ProductSummaryCopyWith(_ProductSummary value, $Res Function(_ProductSummary) _then) = __$ProductSummaryCopyWithImpl;
@override @useResult
$Res call({
 String? baseUnit, bool? batchTracked, String? brand, String? id, List<String>? matchedAliases, String? name, String? packSize, int? price, String? sku, String? status
});




}
/// @nodoc
class __$ProductSummaryCopyWithImpl<$Res>
    implements _$ProductSummaryCopyWith<$Res> {
  __$ProductSummaryCopyWithImpl(this._self, this._then);

  final _ProductSummary _self;
  final $Res Function(_ProductSummary) _then;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseUnit = freezed,Object? batchTracked = freezed,Object? brand = freezed,Object? id = freezed,Object? matchedAliases = freezed,Object? name = freezed,Object? packSize = freezed,Object? price = freezed,Object? sku = freezed,Object? status = freezed,}) {
  return _then(_ProductSummary(
baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batchTracked: freezed == batchTracked ? _self.batchTracked : batchTracked // ignore: cast_nullable_to_non_nullable
as bool?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,matchedAliases: freezed == matchedAliases ? _self._matchedAliases : matchedAliases // ignore: cast_nullable_to_non_nullable
as List<String>?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,packSize: freezed == packSize ? _self.packSize : packSize // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
