// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_batch_pick_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchBatchPickRequest {

 String? get batchNumber;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity;
/// Create a copy of DispatchBatchPickRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchBatchPickRequestCopyWith<DispatchBatchPickRequest> get copyWith => _$DispatchBatchPickRequestCopyWithImpl<DispatchBatchPickRequest>(this as DispatchBatchPickRequest, _$identity);

  /// Serializes this DispatchBatchPickRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchBatchPickRequest&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,batchNumber,quantity);

@override
String toString() {
  return 'DispatchBatchPickRequest(batchNumber: $batchNumber, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $DispatchBatchPickRequestCopyWith<$Res>  {
  factory $DispatchBatchPickRequestCopyWith(DispatchBatchPickRequest value, $Res Function(DispatchBatchPickRequest) _then) = _$DispatchBatchPickRequestCopyWithImpl;
@useResult
$Res call({
 String? batchNumber, String? quantity
});




}
/// @nodoc
class _$DispatchBatchPickRequestCopyWithImpl<$Res>
    implements $DispatchBatchPickRequestCopyWith<$Res> {
  _$DispatchBatchPickRequestCopyWithImpl(this._self, this._then);

  final DispatchBatchPickRequest _self;
  final $Res Function(DispatchBatchPickRequest) _then;

/// Create a copy of DispatchBatchPickRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? batchNumber = freezed,Object? quantity = freezed,}) {
  return _then(_self.copyWith(
batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DispatchBatchPickRequest].
extension DispatchBatchPickRequestPatterns on DispatchBatchPickRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchBatchPickRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchBatchPickRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchBatchPickRequest value)  $default,){
final _that = this;
switch (_that) {
case _DispatchBatchPickRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchBatchPickRequest value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchBatchPickRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? batchNumber,  String? quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchBatchPickRequest() when $default != null:
return $default(_that.batchNumber,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? batchNumber,  String? quantity)  $default,) {final _that = this;
switch (_that) {
case _DispatchBatchPickRequest():
return $default(_that.batchNumber,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? batchNumber,  String? quantity)?  $default,) {final _that = this;
switch (_that) {
case _DispatchBatchPickRequest() when $default != null:
return $default(_that.batchNumber,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchBatchPickRequest implements DispatchBatchPickRequest {
  const _DispatchBatchPickRequest({this.batchNumber, this.quantity});
  factory _DispatchBatchPickRequest.fromJson(Map<String, dynamic> json) => _$DispatchBatchPickRequestFromJson(json);

@override final  String? batchNumber;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;

/// Create a copy of DispatchBatchPickRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchBatchPickRequestCopyWith<_DispatchBatchPickRequest> get copyWith => __$DispatchBatchPickRequestCopyWithImpl<_DispatchBatchPickRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchBatchPickRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchBatchPickRequest&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,batchNumber,quantity);

@override
String toString() {
  return 'DispatchBatchPickRequest(batchNumber: $batchNumber, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$DispatchBatchPickRequestCopyWith<$Res> implements $DispatchBatchPickRequestCopyWith<$Res> {
  factory _$DispatchBatchPickRequestCopyWith(_DispatchBatchPickRequest value, $Res Function(_DispatchBatchPickRequest) _then) = __$DispatchBatchPickRequestCopyWithImpl;
@override @useResult
$Res call({
 String? batchNumber, String? quantity
});




}
/// @nodoc
class __$DispatchBatchPickRequestCopyWithImpl<$Res>
    implements _$DispatchBatchPickRequestCopyWith<$Res> {
  __$DispatchBatchPickRequestCopyWithImpl(this._self, this._then);

  final _DispatchBatchPickRequest _self;
  final $Res Function(_DispatchBatchPickRequest) _then;

/// Create a copy of DispatchBatchPickRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? batchNumber = freezed,Object? quantity = freezed,}) {
  return _then(_DispatchBatchPickRequest(
batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
