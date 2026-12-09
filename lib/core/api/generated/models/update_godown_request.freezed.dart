// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_godown_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateGodownRequest {

 String get name;/// the godown's version as last read
 int get version;
/// Create a copy of UpdateGodownRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateGodownRequestCopyWith<UpdateGodownRequest> get copyWith => _$UpdateGodownRequestCopyWithImpl<UpdateGodownRequest>(this as UpdateGodownRequest, _$identity);

  /// Serializes this UpdateGodownRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateGodownRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,version);

@override
String toString() {
  return 'UpdateGodownRequest(name: $name, version: $version)';
}


}

/// @nodoc
abstract mixin class $UpdateGodownRequestCopyWith<$Res>  {
  factory $UpdateGodownRequestCopyWith(UpdateGodownRequest value, $Res Function(UpdateGodownRequest) _then) = _$UpdateGodownRequestCopyWithImpl;
@useResult
$Res call({
 String name, int version
});




}
/// @nodoc
class _$UpdateGodownRequestCopyWithImpl<$Res>
    implements $UpdateGodownRequestCopyWith<$Res> {
  _$UpdateGodownRequestCopyWithImpl(this._self, this._then);

  final UpdateGodownRequest _self;
  final $Res Function(UpdateGodownRequest) _then;

/// Create a copy of UpdateGodownRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? version = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateGodownRequest].
extension UpdateGodownRequestPatterns on UpdateGodownRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateGodownRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateGodownRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateGodownRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateGodownRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateGodownRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateGodownRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateGodownRequest() when $default != null:
return $default(_that.name,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int version)  $default,) {final _that = this;
switch (_that) {
case _UpdateGodownRequest():
return $default(_that.name,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int version)?  $default,) {final _that = this;
switch (_that) {
case _UpdateGodownRequest() when $default != null:
return $default(_that.name,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateGodownRequest implements UpdateGodownRequest {
  const _UpdateGodownRequest({required this.name, required this.version});
  factory _UpdateGodownRequest.fromJson(Map<String, dynamic> json) => _$UpdateGodownRequestFromJson(json);

@override final  String name;
/// the godown's version as last read
@override final  int version;

/// Create a copy of UpdateGodownRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateGodownRequestCopyWith<_UpdateGodownRequest> get copyWith => __$UpdateGodownRequestCopyWithImpl<_UpdateGodownRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateGodownRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateGodownRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,version);

@override
String toString() {
  return 'UpdateGodownRequest(name: $name, version: $version)';
}


}

/// @nodoc
abstract mixin class _$UpdateGodownRequestCopyWith<$Res> implements $UpdateGodownRequestCopyWith<$Res> {
  factory _$UpdateGodownRequestCopyWith(_UpdateGodownRequest value, $Res Function(_UpdateGodownRequest) _then) = __$UpdateGodownRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, int version
});




}
/// @nodoc
class __$UpdateGodownRequestCopyWithImpl<$Res>
    implements _$UpdateGodownRequestCopyWith<$Res> {
  __$UpdateGodownRequestCopyWithImpl(this._self, this._then);

  final _UpdateGodownRequest _self;
  final $Res Function(_UpdateGodownRequest) _then;

/// Create a copy of UpdateGodownRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? version = null,}) {
  return _then(_UpdateGodownRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
