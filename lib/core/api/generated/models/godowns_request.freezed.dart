// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'godowns_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GodownsRequest {

/// the complete set of godowns after the change; each must belong to this business
 List<String> get godownIds;/// the worker's authorization version as last read
 int get version;
/// Create a copy of GodownsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GodownsRequestCopyWith<GodownsRequest> get copyWith => _$GodownsRequestCopyWithImpl<GodownsRequest>(this as GodownsRequest, _$identity);

  /// Serializes this GodownsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GodownsRequest&&const DeepCollectionEquality().equals(other.godownIds, godownIds)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(godownIds),version);

@override
String toString() {
  return 'GodownsRequest(godownIds: $godownIds, version: $version)';
}


}

/// @nodoc
abstract mixin class $GodownsRequestCopyWith<$Res>  {
  factory $GodownsRequestCopyWith(GodownsRequest value, $Res Function(GodownsRequest) _then) = _$GodownsRequestCopyWithImpl;
@useResult
$Res call({
 List<String> godownIds, int version
});




}
/// @nodoc
class _$GodownsRequestCopyWithImpl<$Res>
    implements $GodownsRequestCopyWith<$Res> {
  _$GodownsRequestCopyWithImpl(this._self, this._then);

  final GodownsRequest _self;
  final $Res Function(GodownsRequest) _then;

/// Create a copy of GodownsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? godownIds = null,Object? version = null,}) {
  return _then(_self.copyWith(
godownIds: null == godownIds ? _self.godownIds : godownIds // ignore: cast_nullable_to_non_nullable
as List<String>,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GodownsRequest].
extension GodownsRequestPatterns on GodownsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GodownsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GodownsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GodownsRequest value)  $default,){
final _that = this;
switch (_that) {
case _GodownsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GodownsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _GodownsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> godownIds,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GodownsRequest() when $default != null:
return $default(_that.godownIds,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> godownIds,  int version)  $default,) {final _that = this;
switch (_that) {
case _GodownsRequest():
return $default(_that.godownIds,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> godownIds,  int version)?  $default,) {final _that = this;
switch (_that) {
case _GodownsRequest() when $default != null:
return $default(_that.godownIds,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GodownsRequest implements GodownsRequest {
  const _GodownsRequest({required final  List<String> godownIds, required this.version}): _godownIds = godownIds;
  factory _GodownsRequest.fromJson(Map<String, dynamic> json) => _$GodownsRequestFromJson(json);

/// the complete set of godowns after the change; each must belong to this business
 final  List<String> _godownIds;
/// the complete set of godowns after the change; each must belong to this business
@override List<String> get godownIds {
  if (_godownIds is EqualUnmodifiableListView) return _godownIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_godownIds);
}

/// the worker's authorization version as last read
@override final  int version;

/// Create a copy of GodownsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GodownsRequestCopyWith<_GodownsRequest> get copyWith => __$GodownsRequestCopyWithImpl<_GodownsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GodownsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GodownsRequest&&const DeepCollectionEquality().equals(other._godownIds, _godownIds)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_godownIds),version);

@override
String toString() {
  return 'GodownsRequest(godownIds: $godownIds, version: $version)';
}


}

/// @nodoc
abstract mixin class _$GodownsRequestCopyWith<$Res> implements $GodownsRequestCopyWith<$Res> {
  factory _$GodownsRequestCopyWith(_GodownsRequest value, $Res Function(_GodownsRequest) _then) = __$GodownsRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> godownIds, int version
});




}
/// @nodoc
class __$GodownsRequestCopyWithImpl<$Res>
    implements _$GodownsRequestCopyWith<$Res> {
  __$GodownsRequestCopyWithImpl(this._self, this._then);

  final _GodownsRequest _self;
  final $Res Function(_GodownsRequest) _then;

/// Create a copy of GodownsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? godownIds = null,Object? version = null,}) {
  return _then(_GodownsRequest(
godownIds: null == godownIds ? _self._godownIds : godownIds // ignore: cast_nullable_to_non_nullable
as List<String>,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
