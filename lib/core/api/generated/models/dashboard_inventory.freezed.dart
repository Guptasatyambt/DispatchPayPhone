// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_inventory.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardInventory {

 int? get godowns; int? get inStock; int? get outOfStock;
/// Create a copy of DashboardInventory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardInventoryCopyWith<DashboardInventory> get copyWith => _$DashboardInventoryCopyWithImpl<DashboardInventory>(this as DashboardInventory, _$identity);

  /// Serializes this DashboardInventory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardInventory&&(identical(other.godowns, godowns) || other.godowns == godowns)&&(identical(other.inStock, inStock) || other.inStock == inStock)&&(identical(other.outOfStock, outOfStock) || other.outOfStock == outOfStock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,godowns,inStock,outOfStock);

@override
String toString() {
  return 'DashboardInventory(godowns: $godowns, inStock: $inStock, outOfStock: $outOfStock)';
}


}

/// @nodoc
abstract mixin class $DashboardInventoryCopyWith<$Res>  {
  factory $DashboardInventoryCopyWith(DashboardInventory value, $Res Function(DashboardInventory) _then) = _$DashboardInventoryCopyWithImpl;
@useResult
$Res call({
 int? godowns, int? inStock, int? outOfStock
});




}
/// @nodoc
class _$DashboardInventoryCopyWithImpl<$Res>
    implements $DashboardInventoryCopyWith<$Res> {
  _$DashboardInventoryCopyWithImpl(this._self, this._then);

  final DashboardInventory _self;
  final $Res Function(DashboardInventory) _then;

/// Create a copy of DashboardInventory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? godowns = freezed,Object? inStock = freezed,Object? outOfStock = freezed,}) {
  return _then(_self.copyWith(
godowns: freezed == godowns ? _self.godowns : godowns // ignore: cast_nullable_to_non_nullable
as int?,inStock: freezed == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as int?,outOfStock: freezed == outOfStock ? _self.outOfStock : outOfStock // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardInventory].
extension DashboardInventoryPatterns on DashboardInventory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardInventory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardInventory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardInventory value)  $default,){
final _that = this;
switch (_that) {
case _DashboardInventory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardInventory value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardInventory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? godowns,  int? inStock,  int? outOfStock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardInventory() when $default != null:
return $default(_that.godowns,_that.inStock,_that.outOfStock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? godowns,  int? inStock,  int? outOfStock)  $default,) {final _that = this;
switch (_that) {
case _DashboardInventory():
return $default(_that.godowns,_that.inStock,_that.outOfStock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? godowns,  int? inStock,  int? outOfStock)?  $default,) {final _that = this;
switch (_that) {
case _DashboardInventory() when $default != null:
return $default(_that.godowns,_that.inStock,_that.outOfStock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardInventory implements DashboardInventory {
  const _DashboardInventory({this.godowns, this.inStock, this.outOfStock});
  factory _DashboardInventory.fromJson(Map<String, dynamic> json) => _$DashboardInventoryFromJson(json);

@override final  int? godowns;
@override final  int? inStock;
@override final  int? outOfStock;

/// Create a copy of DashboardInventory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardInventoryCopyWith<_DashboardInventory> get copyWith => __$DashboardInventoryCopyWithImpl<_DashboardInventory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardInventoryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardInventory&&(identical(other.godowns, godowns) || other.godowns == godowns)&&(identical(other.inStock, inStock) || other.inStock == inStock)&&(identical(other.outOfStock, outOfStock) || other.outOfStock == outOfStock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,godowns,inStock,outOfStock);

@override
String toString() {
  return 'DashboardInventory(godowns: $godowns, inStock: $inStock, outOfStock: $outOfStock)';
}


}

/// @nodoc
abstract mixin class _$DashboardInventoryCopyWith<$Res> implements $DashboardInventoryCopyWith<$Res> {
  factory _$DashboardInventoryCopyWith(_DashboardInventory value, $Res Function(_DashboardInventory) _then) = __$DashboardInventoryCopyWithImpl;
@override @useResult
$Res call({
 int? godowns, int? inStock, int? outOfStock
});




}
/// @nodoc
class __$DashboardInventoryCopyWithImpl<$Res>
    implements _$DashboardInventoryCopyWith<$Res> {
  __$DashboardInventoryCopyWithImpl(this._self, this._then);

  final _DashboardInventory _self;
  final $Res Function(_DashboardInventory) _then;

/// Create a copy of DashboardInventory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? godowns = freezed,Object? inStock = freezed,Object? outOfStock = freezed,}) {
  return _then(_DashboardInventory(
godowns: freezed == godowns ? _self.godowns : godowns // ignore: cast_nullable_to_non_nullable
as int?,inStock: freezed == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as int?,outOfStock: freezed == outOfStock ? _self.outOfStock : outOfStock // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
