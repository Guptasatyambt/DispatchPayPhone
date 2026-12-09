// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnLineRequest {

 String? get dispatchLineId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity;
/// Create a copy of ReturnLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnLineRequestCopyWith<ReturnLineRequest> get copyWith => _$ReturnLineRequestCopyWithImpl<ReturnLineRequest>(this as ReturnLineRequest, _$identity);

  /// Serializes this ReturnLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnLineRequest&&(identical(other.dispatchLineId, dispatchLineId) || other.dispatchLineId == dispatchLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dispatchLineId,quantity);

@override
String toString() {
  return 'ReturnLineRequest(dispatchLineId: $dispatchLineId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $ReturnLineRequestCopyWith<$Res>  {
  factory $ReturnLineRequestCopyWith(ReturnLineRequest value, $Res Function(ReturnLineRequest) _then) = _$ReturnLineRequestCopyWithImpl;
@useResult
$Res call({
 String? dispatchLineId, String? quantity
});




}
/// @nodoc
class _$ReturnLineRequestCopyWithImpl<$Res>
    implements $ReturnLineRequestCopyWith<$Res> {
  _$ReturnLineRequestCopyWithImpl(this._self, this._then);

  final ReturnLineRequest _self;
  final $Res Function(ReturnLineRequest) _then;

/// Create a copy of ReturnLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dispatchLineId = freezed,Object? quantity = freezed,}) {
  return _then(_self.copyWith(
dispatchLineId: freezed == dispatchLineId ? _self.dispatchLineId : dispatchLineId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnLineRequest].
extension ReturnLineRequestPatterns on ReturnLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReturnLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? dispatchLineId,  String? quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnLineRequest() when $default != null:
return $default(_that.dispatchLineId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? dispatchLineId,  String? quantity)  $default,) {final _that = this;
switch (_that) {
case _ReturnLineRequest():
return $default(_that.dispatchLineId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? dispatchLineId,  String? quantity)?  $default,) {final _that = this;
switch (_that) {
case _ReturnLineRequest() when $default != null:
return $default(_that.dispatchLineId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnLineRequest implements ReturnLineRequest {
  const _ReturnLineRequest({this.dispatchLineId, this.quantity});
  factory _ReturnLineRequest.fromJson(Map<String, dynamic> json) => _$ReturnLineRequestFromJson(json);

@override final  String? dispatchLineId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;

/// Create a copy of ReturnLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnLineRequestCopyWith<_ReturnLineRequest> get copyWith => __$ReturnLineRequestCopyWithImpl<_ReturnLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnLineRequest&&(identical(other.dispatchLineId, dispatchLineId) || other.dispatchLineId == dispatchLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dispatchLineId,quantity);

@override
String toString() {
  return 'ReturnLineRequest(dispatchLineId: $dispatchLineId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ReturnLineRequestCopyWith<$Res> implements $ReturnLineRequestCopyWith<$Res> {
  factory _$ReturnLineRequestCopyWith(_ReturnLineRequest value, $Res Function(_ReturnLineRequest) _then) = __$ReturnLineRequestCopyWithImpl;
@override @useResult
$Res call({
 String? dispatchLineId, String? quantity
});




}
/// @nodoc
class __$ReturnLineRequestCopyWithImpl<$Res>
    implements _$ReturnLineRequestCopyWith<$Res> {
  __$ReturnLineRequestCopyWithImpl(this._self, this._then);

  final _ReturnLineRequest _self;
  final $Res Function(_ReturnLineRequest) _then;

/// Create a copy of ReturnLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dispatchLineId = freezed,Object? quantity = freezed,}) {
  return _then(_ReturnLineRequest(
dispatchLineId: freezed == dispatchLineId ? _self.dispatchLineId : dispatchLineId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
