// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_draft_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchDraftRequest {

/// quantities to dispatch; every remaining quantity when omitted
 List<QuantityRequest>? get lines; String? get note;
/// Create a copy of DispatchDraftRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchDraftRequestCopyWith<DispatchDraftRequest> get copyWith => _$DispatchDraftRequestCopyWithImpl<DispatchDraftRequest>(this as DispatchDraftRequest, _$identity);

  /// Serializes this DispatchDraftRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchDraftRequest&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(lines),note);

@override
String toString() {
  return 'DispatchDraftRequest(lines: $lines, note: $note)';
}


}

/// @nodoc
abstract mixin class $DispatchDraftRequestCopyWith<$Res>  {
  factory $DispatchDraftRequestCopyWith(DispatchDraftRequest value, $Res Function(DispatchDraftRequest) _then) = _$DispatchDraftRequestCopyWithImpl;
@useResult
$Res call({
 List<QuantityRequest>? lines, String? note
});




}
/// @nodoc
class _$DispatchDraftRequestCopyWithImpl<$Res>
    implements $DispatchDraftRequestCopyWith<$Res> {
  _$DispatchDraftRequestCopyWithImpl(this._self, this._then);

  final DispatchDraftRequest _self;
  final $Res Function(DispatchDraftRequest) _then;

/// Create a copy of DispatchDraftRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lines = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<QuantityRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DispatchDraftRequest].
extension DispatchDraftRequestPatterns on DispatchDraftRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchDraftRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchDraftRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchDraftRequest value)  $default,){
final _that = this;
switch (_that) {
case _DispatchDraftRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchDraftRequest value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchDraftRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<QuantityRequest>? lines,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchDraftRequest() when $default != null:
return $default(_that.lines,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<QuantityRequest>? lines,  String? note)  $default,) {final _that = this;
switch (_that) {
case _DispatchDraftRequest():
return $default(_that.lines,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<QuantityRequest>? lines,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _DispatchDraftRequest() when $default != null:
return $default(_that.lines,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchDraftRequest implements DispatchDraftRequest {
  const _DispatchDraftRequest({final  List<QuantityRequest>? lines, this.note}): _lines = lines;
  factory _DispatchDraftRequest.fromJson(Map<String, dynamic> json) => _$DispatchDraftRequestFromJson(json);

/// quantities to dispatch; every remaining quantity when omitted
 final  List<QuantityRequest>? _lines;
/// quantities to dispatch; every remaining quantity when omitted
@override List<QuantityRequest>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;

/// Create a copy of DispatchDraftRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchDraftRequestCopyWith<_DispatchDraftRequest> get copyWith => __$DispatchDraftRequestCopyWithImpl<_DispatchDraftRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchDraftRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchDraftRequest&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_lines),note);

@override
String toString() {
  return 'DispatchDraftRequest(lines: $lines, note: $note)';
}


}

/// @nodoc
abstract mixin class _$DispatchDraftRequestCopyWith<$Res> implements $DispatchDraftRequestCopyWith<$Res> {
  factory _$DispatchDraftRequestCopyWith(_DispatchDraftRequest value, $Res Function(_DispatchDraftRequest) _then) = __$DispatchDraftRequestCopyWithImpl;
@override @useResult
$Res call({
 List<QuantityRequest>? lines, String? note
});




}
/// @nodoc
class __$DispatchDraftRequestCopyWithImpl<$Res>
    implements _$DispatchDraftRequestCopyWith<$Res> {
  __$DispatchDraftRequestCopyWithImpl(this._self, this._then);

  final _DispatchDraftRequest _self;
  final $Res Function(_DispatchDraftRequest) _then;

/// Create a copy of DispatchDraftRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lines = freezed,Object? note = freezed,}) {
  return _then(_DispatchDraftRequest(
lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<QuantityRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
