// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'read_all_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadAllResponse {

 int? get marked;
/// Create a copy of ReadAllResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadAllResponseCopyWith<ReadAllResponse> get copyWith => _$ReadAllResponseCopyWithImpl<ReadAllResponse>(this as ReadAllResponse, _$identity);

  /// Serializes this ReadAllResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadAllResponse&&(identical(other.marked, marked) || other.marked == marked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,marked);

@override
String toString() {
  return 'ReadAllResponse(marked: $marked)';
}


}

/// @nodoc
abstract mixin class $ReadAllResponseCopyWith<$Res>  {
  factory $ReadAllResponseCopyWith(ReadAllResponse value, $Res Function(ReadAllResponse) _then) = _$ReadAllResponseCopyWithImpl;
@useResult
$Res call({
 int? marked
});




}
/// @nodoc
class _$ReadAllResponseCopyWithImpl<$Res>
    implements $ReadAllResponseCopyWith<$Res> {
  _$ReadAllResponseCopyWithImpl(this._self, this._then);

  final ReadAllResponse _self;
  final $Res Function(ReadAllResponse) _then;

/// Create a copy of ReadAllResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? marked = freezed,}) {
  return _then(_self.copyWith(
marked: freezed == marked ? _self.marked : marked // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadAllResponse].
extension ReadAllResponsePatterns on ReadAllResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadAllResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadAllResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadAllResponse value)  $default,){
final _that = this;
switch (_that) {
case _ReadAllResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadAllResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ReadAllResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? marked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadAllResponse() when $default != null:
return $default(_that.marked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? marked)  $default,) {final _that = this;
switch (_that) {
case _ReadAllResponse():
return $default(_that.marked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? marked)?  $default,) {final _that = this;
switch (_that) {
case _ReadAllResponse() when $default != null:
return $default(_that.marked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadAllResponse implements ReadAllResponse {
  const _ReadAllResponse({this.marked});
  factory _ReadAllResponse.fromJson(Map<String, dynamic> json) => _$ReadAllResponseFromJson(json);

@override final  int? marked;

/// Create a copy of ReadAllResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadAllResponseCopyWith<_ReadAllResponse> get copyWith => __$ReadAllResponseCopyWithImpl<_ReadAllResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadAllResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadAllResponse&&(identical(other.marked, marked) || other.marked == marked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,marked);

@override
String toString() {
  return 'ReadAllResponse(marked: $marked)';
}


}

/// @nodoc
abstract mixin class _$ReadAllResponseCopyWith<$Res> implements $ReadAllResponseCopyWith<$Res> {
  factory _$ReadAllResponseCopyWith(_ReadAllResponse value, $Res Function(_ReadAllResponse) _then) = __$ReadAllResponseCopyWithImpl;
@override @useResult
$Res call({
 int? marked
});




}
/// @nodoc
class __$ReadAllResponseCopyWithImpl<$Res>
    implements _$ReadAllResponseCopyWith<$Res> {
  __$ReadAllResponseCopyWithImpl(this._self, this._then);

  final _ReadAllResponse _self;
  final $Res Function(_ReadAllResponse) _then;

/// Create a copy of ReadAllResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? marked = freezed,}) {
  return _then(_ReadAllResponse(
marked: freezed == marked ? _self.marked : marked // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
