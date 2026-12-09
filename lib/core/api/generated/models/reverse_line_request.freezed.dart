// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reverse_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReverseLineRequest {

 String? get dispatchLineId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity;
/// Create a copy of ReverseLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReverseLineRequestCopyWith<ReverseLineRequest> get copyWith => _$ReverseLineRequestCopyWithImpl<ReverseLineRequest>(this as ReverseLineRequest, _$identity);

  /// Serializes this ReverseLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReverseLineRequest&&(identical(other.dispatchLineId, dispatchLineId) || other.dispatchLineId == dispatchLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dispatchLineId,quantity);

@override
String toString() {
  return 'ReverseLineRequest(dispatchLineId: $dispatchLineId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $ReverseLineRequestCopyWith<$Res>  {
  factory $ReverseLineRequestCopyWith(ReverseLineRequest value, $Res Function(ReverseLineRequest) _then) = _$ReverseLineRequestCopyWithImpl;
@useResult
$Res call({
 String? dispatchLineId, String? quantity
});




}
/// @nodoc
class _$ReverseLineRequestCopyWithImpl<$Res>
    implements $ReverseLineRequestCopyWith<$Res> {
  _$ReverseLineRequestCopyWithImpl(this._self, this._then);

  final ReverseLineRequest _self;
  final $Res Function(ReverseLineRequest) _then;

/// Create a copy of ReverseLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dispatchLineId = freezed,Object? quantity = freezed,}) {
  return _then(_self.copyWith(
dispatchLineId: freezed == dispatchLineId ? _self.dispatchLineId : dispatchLineId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReverseLineRequest].
extension ReverseLineRequestPatterns on ReverseLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReverseLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReverseLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReverseLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReverseLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReverseLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReverseLineRequest() when $default != null:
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
case _ReverseLineRequest() when $default != null:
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
case _ReverseLineRequest():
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
case _ReverseLineRequest() when $default != null:
return $default(_that.dispatchLineId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReverseLineRequest implements ReverseLineRequest {
  const _ReverseLineRequest({this.dispatchLineId, this.quantity});
  factory _ReverseLineRequest.fromJson(Map<String, dynamic> json) => _$ReverseLineRequestFromJson(json);

@override final  String? dispatchLineId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;

/// Create a copy of ReverseLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReverseLineRequestCopyWith<_ReverseLineRequest> get copyWith => __$ReverseLineRequestCopyWithImpl<_ReverseLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReverseLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReverseLineRequest&&(identical(other.dispatchLineId, dispatchLineId) || other.dispatchLineId == dispatchLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dispatchLineId,quantity);

@override
String toString() {
  return 'ReverseLineRequest(dispatchLineId: $dispatchLineId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ReverseLineRequestCopyWith<$Res> implements $ReverseLineRequestCopyWith<$Res> {
  factory _$ReverseLineRequestCopyWith(_ReverseLineRequest value, $Res Function(_ReverseLineRequest) _then) = __$ReverseLineRequestCopyWithImpl;
@override @useResult
$Res call({
 String? dispatchLineId, String? quantity
});




}
/// @nodoc
class __$ReverseLineRequestCopyWithImpl<$Res>
    implements _$ReverseLineRequestCopyWith<$Res> {
  __$ReverseLineRequestCopyWithImpl(this._self, this._then);

  final _ReverseLineRequest _self;
  final $Res Function(_ReverseLineRequest) _then;

/// Create a copy of ReverseLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dispatchLineId = freezed,Object? quantity = freezed,}) {
  return _then(_ReverseLineRequest(
dispatchLineId: freezed == dispatchLineId ? _self.dispatchLineId : dispatchLineId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
