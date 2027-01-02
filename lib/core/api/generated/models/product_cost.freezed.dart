// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_cost.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductCost {

/// what one base unit costs the business in paise; <code>null</code> when not set
 int? get buyingPrice;
/// Create a copy of ProductCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCostCopyWith<ProductCost> get copyWith => _$ProductCostCopyWithImpl<ProductCost>(this as ProductCost, _$identity);

  /// Serializes this ProductCost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCost&&(identical(other.buyingPrice, buyingPrice) || other.buyingPrice == buyingPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,buyingPrice);

@override
String toString() {
  return 'ProductCost(buyingPrice: $buyingPrice)';
}


}

/// @nodoc
abstract mixin class $ProductCostCopyWith<$Res>  {
  factory $ProductCostCopyWith(ProductCost value, $Res Function(ProductCost) _then) = _$ProductCostCopyWithImpl;
@useResult
$Res call({
 int? buyingPrice
});




}
/// @nodoc
class _$ProductCostCopyWithImpl<$Res>
    implements $ProductCostCopyWith<$Res> {
  _$ProductCostCopyWithImpl(this._self, this._then);

  final ProductCost _self;
  final $Res Function(ProductCost) _then;

/// Create a copy of ProductCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? buyingPrice = freezed,}) {
  return _then(_self.copyWith(
buyingPrice: freezed == buyingPrice ? _self.buyingPrice : buyingPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductCost].
extension ProductCostPatterns on ProductCost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductCost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductCost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductCost value)  $default,){
final _that = this;
switch (_that) {
case _ProductCost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductCost value)?  $default,){
final _that = this;
switch (_that) {
case _ProductCost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? buyingPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductCost() when $default != null:
return $default(_that.buyingPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? buyingPrice)  $default,) {final _that = this;
switch (_that) {
case _ProductCost():
return $default(_that.buyingPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? buyingPrice)?  $default,) {final _that = this;
switch (_that) {
case _ProductCost() when $default != null:
return $default(_that.buyingPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductCost implements ProductCost {
  const _ProductCost({this.buyingPrice});
  factory _ProductCost.fromJson(Map<String, dynamic> json) => _$ProductCostFromJson(json);

/// what one base unit costs the business in paise; <code>null</code> when not set
@override final  int? buyingPrice;

/// Create a copy of ProductCost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCostCopyWith<_ProductCost> get copyWith => __$ProductCostCopyWithImpl<_ProductCost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductCostToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductCost&&(identical(other.buyingPrice, buyingPrice) || other.buyingPrice == buyingPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,buyingPrice);

@override
String toString() {
  return 'ProductCost(buyingPrice: $buyingPrice)';
}


}

/// @nodoc
abstract mixin class _$ProductCostCopyWith<$Res> implements $ProductCostCopyWith<$Res> {
  factory _$ProductCostCopyWith(_ProductCost value, $Res Function(_ProductCost) _then) = __$ProductCostCopyWithImpl;
@override @useResult
$Res call({
 int? buyingPrice
});




}
/// @nodoc
class __$ProductCostCopyWithImpl<$Res>
    implements _$ProductCostCopyWith<$Res> {
  __$ProductCostCopyWithImpl(this._self, this._then);

  final _ProductCost _self;
  final $Res Function(_ProductCost) _then;

/// Create a copy of ProductCost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? buyingPrice = freezed,}) {
  return _then(_ProductCost(
buyingPrice: freezed == buyingPrice ? _self.buyingPrice : buyingPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
