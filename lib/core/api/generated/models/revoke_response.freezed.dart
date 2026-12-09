// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'revoke_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RevokeResponse {

 List<String>? get revokedSessionIds;
/// Create a copy of RevokeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RevokeResponseCopyWith<RevokeResponse> get copyWith => _$RevokeResponseCopyWithImpl<RevokeResponse>(this as RevokeResponse, _$identity);

  /// Serializes this RevokeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RevokeResponse&&const DeepCollectionEquality().equals(other.revokedSessionIds, revokedSessionIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(revokedSessionIds));

@override
String toString() {
  return 'RevokeResponse(revokedSessionIds: $revokedSessionIds)';
}


}

/// @nodoc
abstract mixin class $RevokeResponseCopyWith<$Res>  {
  factory $RevokeResponseCopyWith(RevokeResponse value, $Res Function(RevokeResponse) _then) = _$RevokeResponseCopyWithImpl;
@useResult
$Res call({
 List<String>? revokedSessionIds
});




}
/// @nodoc
class _$RevokeResponseCopyWithImpl<$Res>
    implements $RevokeResponseCopyWith<$Res> {
  _$RevokeResponseCopyWithImpl(this._self, this._then);

  final RevokeResponse _self;
  final $Res Function(RevokeResponse) _then;

/// Create a copy of RevokeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? revokedSessionIds = freezed,}) {
  return _then(_self.copyWith(
revokedSessionIds: freezed == revokedSessionIds ? _self.revokedSessionIds : revokedSessionIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [RevokeResponse].
extension RevokeResponsePatterns on RevokeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RevokeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RevokeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RevokeResponse value)  $default,){
final _that = this;
switch (_that) {
case _RevokeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RevokeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _RevokeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String>? revokedSessionIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RevokeResponse() when $default != null:
return $default(_that.revokedSessionIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String>? revokedSessionIds)  $default,) {final _that = this;
switch (_that) {
case _RevokeResponse():
return $default(_that.revokedSessionIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String>? revokedSessionIds)?  $default,) {final _that = this;
switch (_that) {
case _RevokeResponse() when $default != null:
return $default(_that.revokedSessionIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RevokeResponse implements RevokeResponse {
  const _RevokeResponse({final  List<String>? revokedSessionIds}): _revokedSessionIds = revokedSessionIds;
  factory _RevokeResponse.fromJson(Map<String, dynamic> json) => _$RevokeResponseFromJson(json);

 final  List<String>? _revokedSessionIds;
@override List<String>? get revokedSessionIds {
  final value = _revokedSessionIds;
  if (value == null) return null;
  if (_revokedSessionIds is EqualUnmodifiableListView) return _revokedSessionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of RevokeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RevokeResponseCopyWith<_RevokeResponse> get copyWith => __$RevokeResponseCopyWithImpl<_RevokeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RevokeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RevokeResponse&&const DeepCollectionEquality().equals(other._revokedSessionIds, _revokedSessionIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_revokedSessionIds));

@override
String toString() {
  return 'RevokeResponse(revokedSessionIds: $revokedSessionIds)';
}


}

/// @nodoc
abstract mixin class _$RevokeResponseCopyWith<$Res> implements $RevokeResponseCopyWith<$Res> {
  factory _$RevokeResponseCopyWith(_RevokeResponse value, $Res Function(_RevokeResponse) _then) = __$RevokeResponseCopyWithImpl;
@override @useResult
$Res call({
 List<String>? revokedSessionIds
});




}
/// @nodoc
class __$RevokeResponseCopyWithImpl<$Res>
    implements _$RevokeResponseCopyWith<$Res> {
  __$RevokeResponseCopyWithImpl(this._self, this._then);

  final _RevokeResponse _self;
  final $Res Function(_RevokeResponse) _then;

/// Create a copy of RevokeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? revokedSessionIds = freezed,}) {
  return _then(_RevokeResponse(
revokedSessionIds: freezed == revokedSessionIds ? _self._revokedSessionIds : revokedSessionIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
