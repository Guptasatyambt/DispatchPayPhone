// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quantity_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuantityRequest {

 String? get orderLineId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity;
/// Create a copy of QuantityRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuantityRequestCopyWith<QuantityRequest> get copyWith => _$QuantityRequestCopyWithImpl<QuantityRequest>(this as QuantityRequest, _$identity);

  /// Serializes this QuantityRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuantityRequest&&(identical(other.orderLineId, orderLineId) || other.orderLineId == orderLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderLineId,quantity);

@override
String toString() {
  return 'QuantityRequest(orderLineId: $orderLineId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $QuantityRequestCopyWith<$Res>  {
  factory $QuantityRequestCopyWith(QuantityRequest value, $Res Function(QuantityRequest) _then) = _$QuantityRequestCopyWithImpl;
@useResult
$Res call({
 String? orderLineId, String? quantity
});




}
/// @nodoc
class _$QuantityRequestCopyWithImpl<$Res>
    implements $QuantityRequestCopyWith<$Res> {
  _$QuantityRequestCopyWithImpl(this._self, this._then);

  final QuantityRequest _self;
  final $Res Function(QuantityRequest) _then;

/// Create a copy of QuantityRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderLineId = freezed,Object? quantity = freezed,}) {
  return _then(_self.copyWith(
orderLineId: freezed == orderLineId ? _self.orderLineId : orderLineId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuantityRequest].
extension QuantityRequestPatterns on QuantityRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuantityRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuantityRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuantityRequest value)  $default,){
final _that = this;
switch (_that) {
case _QuantityRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuantityRequest value)?  $default,){
final _that = this;
switch (_that) {
case _QuantityRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? orderLineId,  String? quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuantityRequest() when $default != null:
return $default(_that.orderLineId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? orderLineId,  String? quantity)  $default,) {final _that = this;
switch (_that) {
case _QuantityRequest():
return $default(_that.orderLineId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? orderLineId,  String? quantity)?  $default,) {final _that = this;
switch (_that) {
case _QuantityRequest() when $default != null:
return $default(_that.orderLineId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuantityRequest implements QuantityRequest {
  const _QuantityRequest({this.orderLineId, this.quantity});
  factory _QuantityRequest.fromJson(Map<String, dynamic> json) => _$QuantityRequestFromJson(json);

@override final  String? orderLineId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;

/// Create a copy of QuantityRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuantityRequestCopyWith<_QuantityRequest> get copyWith => __$QuantityRequestCopyWithImpl<_QuantityRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuantityRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuantityRequest&&(identical(other.orderLineId, orderLineId) || other.orderLineId == orderLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderLineId,quantity);

@override
String toString() {
  return 'QuantityRequest(orderLineId: $orderLineId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$QuantityRequestCopyWith<$Res> implements $QuantityRequestCopyWith<$Res> {
  factory _$QuantityRequestCopyWith(_QuantityRequest value, $Res Function(_QuantityRequest) _then) = __$QuantityRequestCopyWithImpl;
@override @useResult
$Res call({
 String? orderLineId, String? quantity
});




}
/// @nodoc
class __$QuantityRequestCopyWithImpl<$Res>
    implements _$QuantityRequestCopyWith<$Res> {
  __$QuantityRequestCopyWithImpl(this._self, this._then);

  final _QuantityRequest _self;
  final $Res Function(_QuantityRequest) _then;

/// Create a copy of QuantityRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderLineId = freezed,Object? quantity = freezed,}) {
  return _then(_QuantityRequest(
orderLineId: freezed == orderLineId ? _self.orderLineId : orderLineId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
