// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reverse_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReverseRequest {

/// quantities to reverse; everything not yet reversed or returned when omitted
 List<ReverseLineRequest>? get lines; String? get note;/// one of {@link ReversalReason ReversalReason}; <code>OTHER</code> needs a note
 String? get reason;
/// Create a copy of ReverseRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReverseRequestCopyWith<ReverseRequest> get copyWith => _$ReverseRequestCopyWithImpl<ReverseRequest>(this as ReverseRequest, _$identity);

  /// Serializes this ReverseRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReverseRequest&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(lines),note,reason);

@override
String toString() {
  return 'ReverseRequest(lines: $lines, note: $note, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ReverseRequestCopyWith<$Res>  {
  factory $ReverseRequestCopyWith(ReverseRequest value, $Res Function(ReverseRequest) _then) = _$ReverseRequestCopyWithImpl;
@useResult
$Res call({
 List<ReverseLineRequest>? lines, String? note, String? reason
});




}
/// @nodoc
class _$ReverseRequestCopyWithImpl<$Res>
    implements $ReverseRequestCopyWith<$Res> {
  _$ReverseRequestCopyWithImpl(this._self, this._then);

  final ReverseRequest _self;
  final $Res Function(ReverseRequest) _then;

/// Create a copy of ReverseRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lines = freezed,Object? note = freezed,Object? reason = freezed,}) {
  return _then(_self.copyWith(
lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<ReverseLineRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReverseRequest].
extension ReverseRequestPatterns on ReverseRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReverseRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReverseRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReverseRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReverseRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReverseRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReverseRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ReverseLineRequest>? lines,  String? note,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReverseRequest() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ReverseLineRequest>? lines,  String? note,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _ReverseRequest():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ReverseLineRequest>? lines,  String? note,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _ReverseRequest() when $default != null:
return $default(_that.lines,_that.note,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReverseRequest implements ReverseRequest {
  const _ReverseRequest({final  List<ReverseLineRequest>? lines, this.note, this.reason}): _lines = lines;
  factory _ReverseRequest.fromJson(Map<String, dynamic> json) => _$ReverseRequestFromJson(json);

/// quantities to reverse; everything not yet reversed or returned when omitted
 final  List<ReverseLineRequest>? _lines;
/// quantities to reverse; everything not yet reversed or returned when omitted
@override List<ReverseLineRequest>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
/// one of {@link ReversalReason ReversalReason}; <code>OTHER</code> needs a note
@override final  String? reason;

/// Create a copy of ReverseRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReverseRequestCopyWith<_ReverseRequest> get copyWith => __$ReverseRequestCopyWithImpl<_ReverseRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReverseRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReverseRequest&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_lines),note,reason);

@override
String toString() {
  return 'ReverseRequest(lines: $lines, note: $note, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ReverseRequestCopyWith<$Res> implements $ReverseRequestCopyWith<$Res> {
  factory _$ReverseRequestCopyWith(_ReverseRequest value, $Res Function(_ReverseRequest) _then) = __$ReverseRequestCopyWithImpl;
@override @useResult
$Res call({
 List<ReverseLineRequest>? lines, String? note, String? reason
});




}
/// @nodoc
class __$ReverseRequestCopyWithImpl<$Res>
    implements _$ReverseRequestCopyWith<$Res> {
  __$ReverseRequestCopyWithImpl(this._self, this._then);

  final _ReverseRequest _self;
  final $Res Function(_ReverseRequest) _then;

/// Create a copy of ReverseRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lines = freezed,Object? note = freezed,Object? reason = freezed,}) {
  return _then(_ReverseRequest(
lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<ReverseLineRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
