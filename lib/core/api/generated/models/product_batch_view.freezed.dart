// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_batch_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductBatchView {

 String? get batchNumber;/// <code>null</code> unless the caller holds {@link Permission#PRODUCT_COST_READ Permission#PRODUCT_COST_READ}
 BatchCost? get cost; DateTime? get createdAt; String? get createdByMembershipId; String? get expiryDate; String? get id; String? get manufactureDate; String? get productId; DateTime? get updatedAt; int? get version;/// shown only to callers who can see the cost
 List<ProductWarning>? get warnings;
/// Create a copy of ProductBatchView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductBatchViewCopyWith<ProductBatchView> get copyWith => _$ProductBatchViewCopyWithImpl<ProductBatchView>(this as ProductBatchView, _$identity);

  /// Serializes this ProductBatchView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductBatchView&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.id, id) || other.id == id)&&(identical(other.manufactureDate, manufactureDate) || other.manufactureDate == manufactureDate)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.warnings, warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,batchNumber,cost,createdAt,createdByMembershipId,expiryDate,id,manufactureDate,productId,updatedAt,version,const DeepCollectionEquality().hash(warnings));

@override
String toString() {
  return 'ProductBatchView(batchNumber: $batchNumber, cost: $cost, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, expiryDate: $expiryDate, id: $id, manufactureDate: $manufactureDate, productId: $productId, updatedAt: $updatedAt, version: $version, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class $ProductBatchViewCopyWith<$Res>  {
  factory $ProductBatchViewCopyWith(ProductBatchView value, $Res Function(ProductBatchView) _then) = _$ProductBatchViewCopyWithImpl;
@useResult
$Res call({
 String? batchNumber, BatchCost? cost, DateTime? createdAt, String? createdByMembershipId, String? expiryDate, String? id, String? manufactureDate, String? productId, DateTime? updatedAt, int? version, List<ProductWarning>? warnings
});


$BatchCostCopyWith<$Res>? get cost;

}
/// @nodoc
class _$ProductBatchViewCopyWithImpl<$Res>
    implements $ProductBatchViewCopyWith<$Res> {
  _$ProductBatchViewCopyWithImpl(this._self, this._then);

  final ProductBatchView _self;
  final $Res Function(ProductBatchView) _then;

/// Create a copy of ProductBatchView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? batchNumber = freezed,Object? cost = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? expiryDate = freezed,Object? id = freezed,Object? manufactureDate = freezed,Object? productId = freezed,Object? updatedAt = freezed,Object? version = freezed,Object? warnings = freezed,}) {
  return _then(_self.copyWith(
batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,cost: freezed == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as BatchCost?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,manufactureDate: freezed == manufactureDate ? _self.manufactureDate : manufactureDate // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,warnings: freezed == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<ProductWarning>?,
  ));
}
/// Create a copy of ProductBatchView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BatchCostCopyWith<$Res>? get cost {
    if (_self.cost == null) {
    return null;
  }

  return $BatchCostCopyWith<$Res>(_self.cost!, (value) {
    return _then(_self.copyWith(cost: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductBatchView].
extension ProductBatchViewPatterns on ProductBatchView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductBatchView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductBatchView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductBatchView value)  $default,){
final _that = this;
switch (_that) {
case _ProductBatchView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductBatchView value)?  $default,){
final _that = this;
switch (_that) {
case _ProductBatchView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? batchNumber,  BatchCost? cost,  DateTime? createdAt,  String? createdByMembershipId,  String? expiryDate,  String? id,  String? manufactureDate,  String? productId,  DateTime? updatedAt,  int? version,  List<ProductWarning>? warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductBatchView() when $default != null:
return $default(_that.batchNumber,_that.cost,_that.createdAt,_that.createdByMembershipId,_that.expiryDate,_that.id,_that.manufactureDate,_that.productId,_that.updatedAt,_that.version,_that.warnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? batchNumber,  BatchCost? cost,  DateTime? createdAt,  String? createdByMembershipId,  String? expiryDate,  String? id,  String? manufactureDate,  String? productId,  DateTime? updatedAt,  int? version,  List<ProductWarning>? warnings)  $default,) {final _that = this;
switch (_that) {
case _ProductBatchView():
return $default(_that.batchNumber,_that.cost,_that.createdAt,_that.createdByMembershipId,_that.expiryDate,_that.id,_that.manufactureDate,_that.productId,_that.updatedAt,_that.version,_that.warnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? batchNumber,  BatchCost? cost,  DateTime? createdAt,  String? createdByMembershipId,  String? expiryDate,  String? id,  String? manufactureDate,  String? productId,  DateTime? updatedAt,  int? version,  List<ProductWarning>? warnings)?  $default,) {final _that = this;
switch (_that) {
case _ProductBatchView() when $default != null:
return $default(_that.batchNumber,_that.cost,_that.createdAt,_that.createdByMembershipId,_that.expiryDate,_that.id,_that.manufactureDate,_that.productId,_that.updatedAt,_that.version,_that.warnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductBatchView implements ProductBatchView {
  const _ProductBatchView({this.batchNumber, this.cost, this.createdAt, this.createdByMembershipId, this.expiryDate, this.id, this.manufactureDate, this.productId, this.updatedAt, this.version, final  List<ProductWarning>? warnings}): _warnings = warnings;
  factory _ProductBatchView.fromJson(Map<String, dynamic> json) => _$ProductBatchViewFromJson(json);

@override final  String? batchNumber;
/// <code>null</code> unless the caller holds {@link Permission#PRODUCT_COST_READ Permission#PRODUCT_COST_READ}
@override final  BatchCost? cost;
@override final  DateTime? createdAt;
@override final  String? createdByMembershipId;
@override final  String? expiryDate;
@override final  String? id;
@override final  String? manufactureDate;
@override final  String? productId;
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


/// Create a copy of ProductBatchView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductBatchViewCopyWith<_ProductBatchView> get copyWith => __$ProductBatchViewCopyWithImpl<_ProductBatchView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductBatchViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductBatchView&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.id, id) || other.id == id)&&(identical(other.manufactureDate, manufactureDate) || other.manufactureDate == manufactureDate)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other._warnings, _warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,batchNumber,cost,createdAt,createdByMembershipId,expiryDate,id,manufactureDate,productId,updatedAt,version,const DeepCollectionEquality().hash(_warnings));

@override
String toString() {
  return 'ProductBatchView(batchNumber: $batchNumber, cost: $cost, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, expiryDate: $expiryDate, id: $id, manufactureDate: $manufactureDate, productId: $productId, updatedAt: $updatedAt, version: $version, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class _$ProductBatchViewCopyWith<$Res> implements $ProductBatchViewCopyWith<$Res> {
  factory _$ProductBatchViewCopyWith(_ProductBatchView value, $Res Function(_ProductBatchView) _then) = __$ProductBatchViewCopyWithImpl;
@override @useResult
$Res call({
 String? batchNumber, BatchCost? cost, DateTime? createdAt, String? createdByMembershipId, String? expiryDate, String? id, String? manufactureDate, String? productId, DateTime? updatedAt, int? version, List<ProductWarning>? warnings
});


@override $BatchCostCopyWith<$Res>? get cost;

}
/// @nodoc
class __$ProductBatchViewCopyWithImpl<$Res>
    implements _$ProductBatchViewCopyWith<$Res> {
  __$ProductBatchViewCopyWithImpl(this._self, this._then);

  final _ProductBatchView _self;
  final $Res Function(_ProductBatchView) _then;

/// Create a copy of ProductBatchView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? batchNumber = freezed,Object? cost = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? expiryDate = freezed,Object? id = freezed,Object? manufactureDate = freezed,Object? productId = freezed,Object? updatedAt = freezed,Object? version = freezed,Object? warnings = freezed,}) {
  return _then(_ProductBatchView(
batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,cost: freezed == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as BatchCost?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,manufactureDate: freezed == manufactureDate ? _self.manufactureDate : manufactureDate // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,warnings: freezed == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<ProductWarning>?,
  ));
}

/// Create a copy of ProductBatchView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BatchCostCopyWith<$Res>? get cost {
    if (_self.cost == null) {
    return null;
  }

  return $BatchCostCopyWith<$Res>(_self.cost!, (value) {
    return _then(_self.copyWith(cost: value));
  });
}
}

// dart format on
