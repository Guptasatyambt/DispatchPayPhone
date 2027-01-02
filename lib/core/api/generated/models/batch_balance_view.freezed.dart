// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'batch_balance_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BatchBalanceView {

 String? get baseUnit; BatchRef? get batch; String? get godownId; String? get godownName; String? get productId; String? get productName;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity; String? get sku; DateTime? get updatedAt;
/// Create a copy of BatchBalanceView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchBalanceViewCopyWith<BatchBalanceView> get copyWith => _$BatchBalanceViewCopyWithImpl<BatchBalanceView>(this as BatchBalanceView, _$identity);

  /// Serializes this BatchBalanceView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchBalanceView&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batch, batch) || other.batch == batch)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseUnit,batch,godownId,godownName,productId,productName,quantity,sku,updatedAt);

@override
String toString() {
  return 'BatchBalanceView(baseUnit: $baseUnit, batch: $batch, godownId: $godownId, godownName: $godownName, productId: $productId, productName: $productName, quantity: $quantity, sku: $sku, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $BatchBalanceViewCopyWith<$Res>  {
  factory $BatchBalanceViewCopyWith(BatchBalanceView value, $Res Function(BatchBalanceView) _then) = _$BatchBalanceViewCopyWithImpl;
@useResult
$Res call({
 String? baseUnit, BatchRef? batch, String? godownId, String? godownName, String? productId, String? productName, String? quantity, String? sku, DateTime? updatedAt
});


$BatchRefCopyWith<$Res>? get batch;

}
/// @nodoc
class _$BatchBalanceViewCopyWithImpl<$Res>
    implements $BatchBalanceViewCopyWith<$Res> {
  _$BatchBalanceViewCopyWithImpl(this._self, this._then);

  final BatchBalanceView _self;
  final $Res Function(BatchBalanceView) _then;

/// Create a copy of BatchBalanceView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseUnit = freezed,Object? batch = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? sku = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batch: freezed == batch ? _self.batch : batch // ignore: cast_nullable_to_non_nullable
as BatchRef?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of BatchBalanceView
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


/// Adds pattern-matching-related methods to [BatchBalanceView].
extension BatchBalanceViewPatterns on BatchBalanceView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchBalanceView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchBalanceView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchBalanceView value)  $default,){
final _that = this;
switch (_that) {
case _BatchBalanceView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchBalanceView value)?  $default,){
final _that = this;
switch (_that) {
case _BatchBalanceView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? baseUnit,  BatchRef? batch,  String? godownId,  String? godownName,  String? productId,  String? productName,  String? quantity,  String? sku,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchBalanceView() when $default != null:
return $default(_that.baseUnit,_that.batch,_that.godownId,_that.godownName,_that.productId,_that.productName,_that.quantity,_that.sku,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? baseUnit,  BatchRef? batch,  String? godownId,  String? godownName,  String? productId,  String? productName,  String? quantity,  String? sku,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _BatchBalanceView():
return $default(_that.baseUnit,_that.batch,_that.godownId,_that.godownName,_that.productId,_that.productName,_that.quantity,_that.sku,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? baseUnit,  BatchRef? batch,  String? godownId,  String? godownName,  String? productId,  String? productName,  String? quantity,  String? sku,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _BatchBalanceView() when $default != null:
return $default(_that.baseUnit,_that.batch,_that.godownId,_that.godownName,_that.productId,_that.productName,_that.quantity,_that.sku,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatchBalanceView implements BatchBalanceView {
  const _BatchBalanceView({this.baseUnit, this.batch, this.godownId, this.godownName, this.productId, this.productName, this.quantity, this.sku, this.updatedAt});
  factory _BatchBalanceView.fromJson(Map<String, dynamic> json) => _$BatchBalanceViewFromJson(json);

@override final  String? baseUnit;
@override final  BatchRef? batch;
@override final  String? godownId;
@override final  String? godownName;
@override final  String? productId;
@override final  String? productName;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
@override final  String? sku;
@override final  DateTime? updatedAt;

/// Create a copy of BatchBalanceView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchBalanceViewCopyWith<_BatchBalanceView> get copyWith => __$BatchBalanceViewCopyWithImpl<_BatchBalanceView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatchBalanceViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchBalanceView&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batch, batch) || other.batch == batch)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseUnit,batch,godownId,godownName,productId,productName,quantity,sku,updatedAt);

@override
String toString() {
  return 'BatchBalanceView(baseUnit: $baseUnit, batch: $batch, godownId: $godownId, godownName: $godownName, productId: $productId, productName: $productName, quantity: $quantity, sku: $sku, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$BatchBalanceViewCopyWith<$Res> implements $BatchBalanceViewCopyWith<$Res> {
  factory _$BatchBalanceViewCopyWith(_BatchBalanceView value, $Res Function(_BatchBalanceView) _then) = __$BatchBalanceViewCopyWithImpl;
@override @useResult
$Res call({
 String? baseUnit, BatchRef? batch, String? godownId, String? godownName, String? productId, String? productName, String? quantity, String? sku, DateTime? updatedAt
});


@override $BatchRefCopyWith<$Res>? get batch;

}
/// @nodoc
class __$BatchBalanceViewCopyWithImpl<$Res>
    implements _$BatchBalanceViewCopyWith<$Res> {
  __$BatchBalanceViewCopyWithImpl(this._self, this._then);

  final _BatchBalanceView _self;
  final $Res Function(_BatchBalanceView) _then;

/// Create a copy of BatchBalanceView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseUnit = freezed,Object? batch = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? sku = freezed,Object? updatedAt = freezed,}) {
  return _then(_BatchBalanceView(
baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batch: freezed == batch ? _self.batch : batch // ignore: cast_nullable_to_non_nullable
as BatchRef?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of BatchBalanceView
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
