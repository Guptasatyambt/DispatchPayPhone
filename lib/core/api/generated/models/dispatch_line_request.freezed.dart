// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchLineRequest {

/// for a batch-tracked product, the batches to take it from (adding up to.
///                 <code>quantity</code>); omitted, confirmation takes the soonest-expiring ones.
 List<DispatchBatchPickRequest>? get batches; String? get orderLineId; String? get productId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity; String? get unit;
/// Create a copy of DispatchLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchLineRequestCopyWith<DispatchLineRequest> get copyWith => _$DispatchLineRequestCopyWithImpl<DispatchLineRequest>(this as DispatchLineRequest, _$identity);

  /// Serializes this DispatchLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchLineRequest&&const DeepCollectionEquality().equals(other.batches, batches)&&(identical(other.orderLineId, orderLineId) || other.orderLineId == orderLineId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(batches),orderLineId,productId,quantity,unit);

@override
String toString() {
  return 'DispatchLineRequest(batches: $batches, orderLineId: $orderLineId, productId: $productId, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $DispatchLineRequestCopyWith<$Res>  {
  factory $DispatchLineRequestCopyWith(DispatchLineRequest value, $Res Function(DispatchLineRequest) _then) = _$DispatchLineRequestCopyWithImpl;
@useResult
$Res call({
 List<DispatchBatchPickRequest>? batches, String? orderLineId, String? productId, String? quantity, String? unit
});




}
/// @nodoc
class _$DispatchLineRequestCopyWithImpl<$Res>
    implements $DispatchLineRequestCopyWith<$Res> {
  _$DispatchLineRequestCopyWithImpl(this._self, this._then);

  final DispatchLineRequest _self;
  final $Res Function(DispatchLineRequest) _then;

/// Create a copy of DispatchLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? batches = freezed,Object? orderLineId = freezed,Object? productId = freezed,Object? quantity = freezed,Object? unit = freezed,}) {
  return _then(_self.copyWith(
batches: freezed == batches ? _self.batches : batches // ignore: cast_nullable_to_non_nullable
as List<DispatchBatchPickRequest>?,orderLineId: freezed == orderLineId ? _self.orderLineId : orderLineId // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DispatchLineRequest].
extension DispatchLineRequestPatterns on DispatchLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _DispatchLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DispatchBatchPickRequest>? batches,  String? orderLineId,  String? productId,  String? quantity,  String? unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchLineRequest() when $default != null:
return $default(_that.batches,_that.orderLineId,_that.productId,_that.quantity,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DispatchBatchPickRequest>? batches,  String? orderLineId,  String? productId,  String? quantity,  String? unit)  $default,) {final _that = this;
switch (_that) {
case _DispatchLineRequest():
return $default(_that.batches,_that.orderLineId,_that.productId,_that.quantity,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DispatchBatchPickRequest>? batches,  String? orderLineId,  String? productId,  String? quantity,  String? unit)?  $default,) {final _that = this;
switch (_that) {
case _DispatchLineRequest() when $default != null:
return $default(_that.batches,_that.orderLineId,_that.productId,_that.quantity,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchLineRequest implements DispatchLineRequest {
  const _DispatchLineRequest({final  List<DispatchBatchPickRequest>? batches, this.orderLineId, this.productId, this.quantity, this.unit}): _batches = batches;
  factory _DispatchLineRequest.fromJson(Map<String, dynamic> json) => _$DispatchLineRequestFromJson(json);

/// for a batch-tracked product, the batches to take it from (adding up to.
///                 <code>quantity</code>); omitted, confirmation takes the soonest-expiring ones.
 final  List<DispatchBatchPickRequest>? _batches;
/// for a batch-tracked product, the batches to take it from (adding up to.
///                 <code>quantity</code>); omitted, confirmation takes the soonest-expiring ones.
@override List<DispatchBatchPickRequest>? get batches {
  final value = _batches;
  if (value == null) return null;
  if (_batches is EqualUnmodifiableListView) return _batches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? orderLineId;
@override final  String? productId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
@override final  String? unit;

/// Create a copy of DispatchLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchLineRequestCopyWith<_DispatchLineRequest> get copyWith => __$DispatchLineRequestCopyWithImpl<_DispatchLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchLineRequest&&const DeepCollectionEquality().equals(other._batches, _batches)&&(identical(other.orderLineId, orderLineId) || other.orderLineId == orderLineId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_batches),orderLineId,productId,quantity,unit);

@override
String toString() {
  return 'DispatchLineRequest(batches: $batches, orderLineId: $orderLineId, productId: $productId, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$DispatchLineRequestCopyWith<$Res> implements $DispatchLineRequestCopyWith<$Res> {
  factory _$DispatchLineRequestCopyWith(_DispatchLineRequest value, $Res Function(_DispatchLineRequest) _then) = __$DispatchLineRequestCopyWithImpl;
@override @useResult
$Res call({
 List<DispatchBatchPickRequest>? batches, String? orderLineId, String? productId, String? quantity, String? unit
});




}
/// @nodoc
class __$DispatchLineRequestCopyWithImpl<$Res>
    implements _$DispatchLineRequestCopyWith<$Res> {
  __$DispatchLineRequestCopyWithImpl(this._self, this._then);

  final _DispatchLineRequest _self;
  final $Res Function(_DispatchLineRequest) _then;

/// Create a copy of DispatchLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? batches = freezed,Object? orderLineId = freezed,Object? productId = freezed,Object? quantity = freezed,Object? unit = freezed,}) {
  return _then(_DispatchLineRequest(
batches: freezed == batches ? _self._batches : batches // ignore: cast_nullable_to_non_nullable
as List<DispatchBatchPickRequest>?,orderLineId: freezed == orderLineId ? _self.orderLineId : orderLineId // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
