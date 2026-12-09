// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockLineRequest {

 String get productId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String get quantity;/// any unit the product counts in; its base unit when omitted
 String? get unit;
/// Create a copy of StockLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockLineRequestCopyWith<StockLineRequest> get copyWith => _$StockLineRequestCopyWithImpl<StockLineRequest>(this as StockLineRequest, _$identity);

  /// Serializes this StockLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockLineRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,quantity,unit);

@override
String toString() {
  return 'StockLineRequest(productId: $productId, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $StockLineRequestCopyWith<$Res>  {
  factory $StockLineRequestCopyWith(StockLineRequest value, $Res Function(StockLineRequest) _then) = _$StockLineRequestCopyWithImpl;
@useResult
$Res call({
 String productId, String quantity, String? unit
});




}
/// @nodoc
class _$StockLineRequestCopyWithImpl<$Res>
    implements $StockLineRequestCopyWith<$Res> {
  _$StockLineRequestCopyWithImpl(this._self, this._then);

  final StockLineRequest _self;
  final $Res Function(StockLineRequest) _then;

/// Create a copy of StockLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? quantity = null,Object? unit = freezed,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockLineRequest].
extension StockLineRequestPatterns on StockLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _StockLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _StockLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String quantity,  String? unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockLineRequest() when $default != null:
return $default(_that.productId,_that.quantity,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String quantity,  String? unit)  $default,) {final _that = this;
switch (_that) {
case _StockLineRequest():
return $default(_that.productId,_that.quantity,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String quantity,  String? unit)?  $default,) {final _that = this;
switch (_that) {
case _StockLineRequest() when $default != null:
return $default(_that.productId,_that.quantity,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StockLineRequest implements StockLineRequest {
  const _StockLineRequest({required this.productId, required this.quantity, this.unit});
  factory _StockLineRequest.fromJson(Map<String, dynamic> json) => _$StockLineRequestFromJson(json);

@override final  String productId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String quantity;
/// any unit the product counts in; its base unit when omitted
@override final  String? unit;

/// Create a copy of StockLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockLineRequestCopyWith<_StockLineRequest> get copyWith => __$StockLineRequestCopyWithImpl<_StockLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StockLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockLineRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,quantity,unit);

@override
String toString() {
  return 'StockLineRequest(productId: $productId, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$StockLineRequestCopyWith<$Res> implements $StockLineRequestCopyWith<$Res> {
  factory _$StockLineRequestCopyWith(_StockLineRequest value, $Res Function(_StockLineRequest) _then) = __$StockLineRequestCopyWithImpl;
@override @useResult
$Res call({
 String productId, String quantity, String? unit
});




}
/// @nodoc
class __$StockLineRequestCopyWithImpl<$Res>
    implements _$StockLineRequestCopyWith<$Res> {
  __$StockLineRequestCopyWithImpl(this._self, this._then);

  final _StockLineRequest _self;
  final $Res Function(_StockLineRequest) _then;

/// Create a copy of StockLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? quantity = null,Object? unit = freezed,}) {
  return _then(_StockLineRequest(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
