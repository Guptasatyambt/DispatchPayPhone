// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grants_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GrantsRequest {

/// the complete set of grants after the change; must come from the catalog
 List<String> get permissions;/// the worker's authorization version as last read
 int get version;
/// Create a copy of GrantsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GrantsRequestCopyWith<GrantsRequest> get copyWith => _$GrantsRequestCopyWithImpl<GrantsRequest>(this as GrantsRequest, _$identity);

  /// Serializes this GrantsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GrantsRequest&&const DeepCollectionEquality().equals(other.permissions, permissions)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(permissions),version);

@override
String toString() {
  return 'GrantsRequest(permissions: $permissions, version: $version)';
}


}

/// @nodoc
abstract mixin class $GrantsRequestCopyWith<$Res>  {
  factory $GrantsRequestCopyWith(GrantsRequest value, $Res Function(GrantsRequest) _then) = _$GrantsRequestCopyWithImpl;
@useResult
$Res call({
 List<String> permissions, int version
});




}
/// @nodoc
class _$GrantsRequestCopyWithImpl<$Res>
    implements $GrantsRequestCopyWith<$Res> {
  _$GrantsRequestCopyWithImpl(this._self, this._then);

  final GrantsRequest _self;
  final $Res Function(GrantsRequest) _then;

/// Create a copy of GrantsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? permissions = null,Object? version = null,}) {
  return _then(_self.copyWith(
permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GrantsRequest].
extension GrantsRequestPatterns on GrantsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GrantsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GrantsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GrantsRequest value)  $default,){
final _that = this;
switch (_that) {
case _GrantsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GrantsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _GrantsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> permissions,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GrantsRequest() when $default != null:
return $default(_that.permissions,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> permissions,  int version)  $default,) {final _that = this;
switch (_that) {
case _GrantsRequest():
return $default(_that.permissions,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> permissions,  int version)?  $default,) {final _that = this;
switch (_that) {
case _GrantsRequest() when $default != null:
return $default(_that.permissions,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GrantsRequest implements GrantsRequest {
  const _GrantsRequest({required final  List<String> permissions, required this.version}): _permissions = permissions;
  factory _GrantsRequest.fromJson(Map<String, dynamic> json) => _$GrantsRequestFromJson(json);

/// the complete set of grants after the change; must come from the catalog
 final  List<String> _permissions;
/// the complete set of grants after the change; must come from the catalog
@override List<String> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}

/// the worker's authorization version as last read
@override final  int version;

/// Create a copy of GrantsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GrantsRequestCopyWith<_GrantsRequest> get copyWith => __$GrantsRequestCopyWithImpl<_GrantsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GrantsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GrantsRequest&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_permissions),version);

@override
String toString() {
  return 'GrantsRequest(permissions: $permissions, version: $version)';
}


}

/// @nodoc
abstract mixin class _$GrantsRequestCopyWith<$Res> implements $GrantsRequestCopyWith<$Res> {
  factory _$GrantsRequestCopyWith(_GrantsRequest value, $Res Function(_GrantsRequest) _then) = __$GrantsRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> permissions, int version
});




}
/// @nodoc
class __$GrantsRequestCopyWithImpl<$Res>
    implements _$GrantsRequestCopyWith<$Res> {
  __$GrantsRequestCopyWithImpl(this._self, this._then);

  final _GrantsRequest _self;
  final $Res Function(_GrantsRequest) _then;

/// Create a copy of GrantsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? permissions = null,Object? version = null,}) {
  return _then(_GrantsRequest(
permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
