// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_godown_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateGodownRequest {

 String get name;
/// Create a copy of CreateGodownRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateGodownRequestCopyWith<CreateGodownRequest> get copyWith => _$CreateGodownRequestCopyWithImpl<CreateGodownRequest>(this as CreateGodownRequest, _$identity);

  /// Serializes this CreateGodownRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateGodownRequest&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'CreateGodownRequest(name: $name)';
}


}

/// @nodoc
abstract mixin class $CreateGodownRequestCopyWith<$Res>  {
  factory $CreateGodownRequestCopyWith(CreateGodownRequest value, $Res Function(CreateGodownRequest) _then) = _$CreateGodownRequestCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$CreateGodownRequestCopyWithImpl<$Res>
    implements $CreateGodownRequestCopyWith<$Res> {
  _$CreateGodownRequestCopyWithImpl(this._self, this._then);

  final CreateGodownRequest _self;
  final $Res Function(CreateGodownRequest) _then;

/// Create a copy of CreateGodownRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateGodownRequest].
extension CreateGodownRequestPatterns on CreateGodownRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateGodownRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateGodownRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateGodownRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateGodownRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateGodownRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateGodownRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateGodownRequest() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _CreateGodownRequest():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _CreateGodownRequest() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateGodownRequest implements CreateGodownRequest {
  const _CreateGodownRequest({required this.name});
  factory _CreateGodownRequest.fromJson(Map<String, dynamic> json) => _$CreateGodownRequestFromJson(json);

@override final  String name;

/// Create a copy of CreateGodownRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateGodownRequestCopyWith<_CreateGodownRequest> get copyWith => __$CreateGodownRequestCopyWithImpl<_CreateGodownRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateGodownRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateGodownRequest&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'CreateGodownRequest(name: $name)';
}


}

/// @nodoc
abstract mixin class _$CreateGodownRequestCopyWith<$Res> implements $CreateGodownRequestCopyWith<$Res> {
  factory _$CreateGodownRequestCopyWith(_CreateGodownRequest value, $Res Function(_CreateGodownRequest) _then) = __$CreateGodownRequestCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$CreateGodownRequestCopyWithImpl<$Res>
    implements _$CreateGodownRequestCopyWith<$Res> {
  __$CreateGodownRequestCopyWithImpl(this._self, this._then);

  final _CreateGodownRequest _self;
  final $Res Function(_CreateGodownRequest) _then;

/// Create a copy of CreateGodownRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_CreateGodownRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
