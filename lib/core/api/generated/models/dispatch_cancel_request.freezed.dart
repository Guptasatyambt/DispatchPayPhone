// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_cancel_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchCancelRequest {

 String? get note;/// one of {@link DispatchCancelReason DispatchCancelReason}; <code>OTHER</code> needs a note
 String? get reason;
/// Create a copy of DispatchCancelRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchCancelRequestCopyWith<DispatchCancelRequest> get copyWith => _$DispatchCancelRequestCopyWithImpl<DispatchCancelRequest>(this as DispatchCancelRequest, _$identity);

  /// Serializes this DispatchCancelRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchCancelRequest&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,note,reason);

@override
String toString() {
  return 'DispatchCancelRequest(note: $note, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $DispatchCancelRequestCopyWith<$Res>  {
  factory $DispatchCancelRequestCopyWith(DispatchCancelRequest value, $Res Function(DispatchCancelRequest) _then) = _$DispatchCancelRequestCopyWithImpl;
@useResult
$Res call({
 String? note, String? reason
});




}
/// @nodoc
class _$DispatchCancelRequestCopyWithImpl<$Res>
    implements $DispatchCancelRequestCopyWith<$Res> {
  _$DispatchCancelRequestCopyWithImpl(this._self, this._then);

  final DispatchCancelRequest _self;
  final $Res Function(DispatchCancelRequest) _then;

/// Create a copy of DispatchCancelRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? note = freezed,Object? reason = freezed,}) {
  return _then(_self.copyWith(
note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DispatchCancelRequest].
extension DispatchCancelRequestPatterns on DispatchCancelRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchCancelRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchCancelRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchCancelRequest value)  $default,){
final _that = this;
switch (_that) {
case _DispatchCancelRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchCancelRequest value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchCancelRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? note,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchCancelRequest() when $default != null:
return $default(_that.note,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? note,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _DispatchCancelRequest():
return $default(_that.note,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? note,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _DispatchCancelRequest() when $default != null:
return $default(_that.note,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchCancelRequest implements DispatchCancelRequest {
  const _DispatchCancelRequest({this.note, this.reason});
  factory _DispatchCancelRequest.fromJson(Map<String, dynamic> json) => _$DispatchCancelRequestFromJson(json);

@override final  String? note;
/// one of {@link DispatchCancelReason DispatchCancelReason}; <code>OTHER</code> needs a note
@override final  String? reason;

/// Create a copy of DispatchCancelRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchCancelRequestCopyWith<_DispatchCancelRequest> get copyWith => __$DispatchCancelRequestCopyWithImpl<_DispatchCancelRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchCancelRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchCancelRequest&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,note,reason);

@override
String toString() {
  return 'DispatchCancelRequest(note: $note, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$DispatchCancelRequestCopyWith<$Res> implements $DispatchCancelRequestCopyWith<$Res> {
  factory _$DispatchCancelRequestCopyWith(_DispatchCancelRequest value, $Res Function(_DispatchCancelRequest) _then) = __$DispatchCancelRequestCopyWithImpl;
@override @useResult
$Res call({
 String? note, String? reason
});




}
/// @nodoc
class __$DispatchCancelRequestCopyWithImpl<$Res>
    implements _$DispatchCancelRequestCopyWith<$Res> {
  __$DispatchCancelRequestCopyWithImpl(this._self, this._then);

  final _DispatchCancelRequest _self;
  final $Res Function(_DispatchCancelRequest) _then;

/// Create a copy of DispatchCancelRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? note = freezed,Object? reason = freezed,}) {
  return _then(_DispatchCancelRequest(
note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
