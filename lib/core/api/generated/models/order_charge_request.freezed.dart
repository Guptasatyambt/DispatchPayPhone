// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_charge_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderChargeRequest {

 int? get amount; String? get label;
/// Create a copy of OrderChargeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderChargeRequestCopyWith<OrderChargeRequest> get copyWith => _$OrderChargeRequestCopyWithImpl<OrderChargeRequest>(this as OrderChargeRequest, _$identity);

  /// Serializes this OrderChargeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderChargeRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,label);

@override
String toString() {
  return 'OrderChargeRequest(amount: $amount, label: $label)';
}


}

/// @nodoc
abstract mixin class $OrderChargeRequestCopyWith<$Res>  {
  factory $OrderChargeRequestCopyWith(OrderChargeRequest value, $Res Function(OrderChargeRequest) _then) = _$OrderChargeRequestCopyWithImpl;
@useResult
$Res call({
 int? amount, String? label
});




}
/// @nodoc
class _$OrderChargeRequestCopyWithImpl<$Res>
    implements $OrderChargeRequestCopyWith<$Res> {
  _$OrderChargeRequestCopyWithImpl(this._self, this._then);

  final OrderChargeRequest _self;
  final $Res Function(OrderChargeRequest) _then;

/// Create a copy of OrderChargeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? label = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderChargeRequest].
extension OrderChargeRequestPatterns on OrderChargeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderChargeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderChargeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderChargeRequest value)  $default,){
final _that = this;
switch (_that) {
case _OrderChargeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderChargeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _OrderChargeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderChargeRequest() when $default != null:
return $default(_that.amount,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? label)  $default,) {final _that = this;
switch (_that) {
case _OrderChargeRequest():
return $default(_that.amount,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? label)?  $default,) {final _that = this;
switch (_that) {
case _OrderChargeRequest() when $default != null:
return $default(_that.amount,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderChargeRequest implements OrderChargeRequest {
  const _OrderChargeRequest({this.amount, this.label});
  factory _OrderChargeRequest.fromJson(Map<String, dynamic> json) => _$OrderChargeRequestFromJson(json);

@override final  int? amount;
@override final  String? label;

/// Create a copy of OrderChargeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderChargeRequestCopyWith<_OrderChargeRequest> get copyWith => __$OrderChargeRequestCopyWithImpl<_OrderChargeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderChargeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderChargeRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,label);

@override
String toString() {
  return 'OrderChargeRequest(amount: $amount, label: $label)';
}


}

/// @nodoc
abstract mixin class _$OrderChargeRequestCopyWith<$Res> implements $OrderChargeRequestCopyWith<$Res> {
  factory _$OrderChargeRequestCopyWith(_OrderChargeRequest value, $Res Function(_OrderChargeRequest) _then) = __$OrderChargeRequestCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? label
});




}
/// @nodoc
class __$OrderChargeRequestCopyWithImpl<$Res>
    implements _$OrderChargeRequestCopyWith<$Res> {
  __$OrderChargeRequestCopyWithImpl(this._self, this._then);

  final _OrderChargeRequest _self;
  final $Res Function(_OrderChargeRequest) _then;

/// Create a copy of OrderChargeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? label = freezed,}) {
  return _then(_OrderChargeRequest(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
