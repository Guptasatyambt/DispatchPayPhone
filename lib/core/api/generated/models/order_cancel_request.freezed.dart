// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_cancel_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderCancelRequest {

/// quantities to cancel; every remaining quantity when omitted (the only choice for a draft)
 List<QuantityRequest>? get lines; String? get note;/// one of {@link CancellationReason CancellationReason}; <code>OTHER</code> needs a note
 String? get reason;
/// Create a copy of OrderCancelRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCancelRequestCopyWith<OrderCancelRequest> get copyWith => _$OrderCancelRequestCopyWithImpl<OrderCancelRequest>(this as OrderCancelRequest, _$identity);

  /// Serializes this OrderCancelRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderCancelRequest&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(lines),note,reason);

@override
String toString() {
  return 'OrderCancelRequest(lines: $lines, note: $note, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $OrderCancelRequestCopyWith<$Res>  {
  factory $OrderCancelRequestCopyWith(OrderCancelRequest value, $Res Function(OrderCancelRequest) _then) = _$OrderCancelRequestCopyWithImpl;
@useResult
$Res call({
 List<QuantityRequest>? lines, String? note, String? reason
});




}
/// @nodoc
class _$OrderCancelRequestCopyWithImpl<$Res>
    implements $OrderCancelRequestCopyWith<$Res> {
  _$OrderCancelRequestCopyWithImpl(this._self, this._then);

  final OrderCancelRequest _self;
  final $Res Function(OrderCancelRequest) _then;

/// Create a copy of OrderCancelRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lines = freezed,Object? note = freezed,Object? reason = freezed,}) {
  return _then(_self.copyWith(
lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<QuantityRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderCancelRequest].
extension OrderCancelRequestPatterns on OrderCancelRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderCancelRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderCancelRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderCancelRequest value)  $default,){
final _that = this;
switch (_that) {
case _OrderCancelRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderCancelRequest value)?  $default,){
final _that = this;
switch (_that) {
case _OrderCancelRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<QuantityRequest>? lines,  String? note,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderCancelRequest() when $default != null:
return $default(_that.lines,_that.note,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<QuantityRequest>? lines,  String? note,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _OrderCancelRequest():
return $default(_that.lines,_that.note,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<QuantityRequest>? lines,  String? note,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _OrderCancelRequest() when $default != null:
return $default(_that.lines,_that.note,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderCancelRequest implements OrderCancelRequest {
  const _OrderCancelRequest({final  List<QuantityRequest>? lines, this.note, this.reason}): _lines = lines;
  factory _OrderCancelRequest.fromJson(Map<String, dynamic> json) => _$OrderCancelRequestFromJson(json);

/// quantities to cancel; every remaining quantity when omitted (the only choice for a draft)
 final  List<QuantityRequest>? _lines;
/// quantities to cancel; every remaining quantity when omitted (the only choice for a draft)
@override List<QuantityRequest>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
/// one of {@link CancellationReason CancellationReason}; <code>OTHER</code> needs a note
@override final  String? reason;

/// Create a copy of OrderCancelRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCancelRequestCopyWith<_OrderCancelRequest> get copyWith => __$OrderCancelRequestCopyWithImpl<_OrderCancelRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderCancelRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderCancelRequest&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_lines),note,reason);

@override
String toString() {
  return 'OrderCancelRequest(lines: $lines, note: $note, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$OrderCancelRequestCopyWith<$Res> implements $OrderCancelRequestCopyWith<$Res> {
  factory _$OrderCancelRequestCopyWith(_OrderCancelRequest value, $Res Function(_OrderCancelRequest) _then) = __$OrderCancelRequestCopyWithImpl;
@override @useResult
$Res call({
 List<QuantityRequest>? lines, String? note, String? reason
});




}
/// @nodoc
class __$OrderCancelRequestCopyWithImpl<$Res>
    implements _$OrderCancelRequestCopyWith<$Res> {
  __$OrderCancelRequestCopyWithImpl(this._self, this._then);

  final _OrderCancelRequest _self;
  final $Res Function(_OrderCancelRequest) _then;

/// Create a copy of OrderCancelRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lines = freezed,Object? note = freezed,Object? reason = freezed,}) {
  return _then(_OrderCancelRequest(
lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<QuantityRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
