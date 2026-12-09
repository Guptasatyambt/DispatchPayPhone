// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'revoke_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RevokeRequest {

 RevokeRequestScope get scope; String? get sessionId; bool? get sessionIdMatchingScope;
/// Create a copy of RevokeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RevokeRequestCopyWith<RevokeRequest> get copyWith => _$RevokeRequestCopyWithImpl<RevokeRequest>(this as RevokeRequest, _$identity);

  /// Serializes this RevokeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RevokeRequest&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.sessionIdMatchingScope, sessionIdMatchingScope) || other.sessionIdMatchingScope == sessionIdMatchingScope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,scope,sessionId,sessionIdMatchingScope);

@override
String toString() {
  return 'RevokeRequest(scope: $scope, sessionId: $sessionId, sessionIdMatchingScope: $sessionIdMatchingScope)';
}


}

/// @nodoc
abstract mixin class $RevokeRequestCopyWith<$Res>  {
  factory $RevokeRequestCopyWith(RevokeRequest value, $Res Function(RevokeRequest) _then) = _$RevokeRequestCopyWithImpl;
@useResult
$Res call({
 RevokeRequestScope scope, String? sessionId, bool? sessionIdMatchingScope
});




}
/// @nodoc
class _$RevokeRequestCopyWithImpl<$Res>
    implements $RevokeRequestCopyWith<$Res> {
  _$RevokeRequestCopyWithImpl(this._self, this._then);

  final RevokeRequest _self;
  final $Res Function(RevokeRequest) _then;

/// Create a copy of RevokeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scope = null,Object? sessionId = freezed,Object? sessionIdMatchingScope = freezed,}) {
  return _then(_self.copyWith(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as RevokeRequestScope,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,sessionIdMatchingScope: freezed == sessionIdMatchingScope ? _self.sessionIdMatchingScope : sessionIdMatchingScope // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [RevokeRequest].
extension RevokeRequestPatterns on RevokeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RevokeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RevokeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RevokeRequest value)  $default,){
final _that = this;
switch (_that) {
case _RevokeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RevokeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RevokeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RevokeRequestScope scope,  String? sessionId,  bool? sessionIdMatchingScope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RevokeRequest() when $default != null:
return $default(_that.scope,_that.sessionId,_that.sessionIdMatchingScope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RevokeRequestScope scope,  String? sessionId,  bool? sessionIdMatchingScope)  $default,) {final _that = this;
switch (_that) {
case _RevokeRequest():
return $default(_that.scope,_that.sessionId,_that.sessionIdMatchingScope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RevokeRequestScope scope,  String? sessionId,  bool? sessionIdMatchingScope)?  $default,) {final _that = this;
switch (_that) {
case _RevokeRequest() when $default != null:
return $default(_that.scope,_that.sessionId,_that.sessionIdMatchingScope);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RevokeRequest implements RevokeRequest {
  const _RevokeRequest({required this.scope, this.sessionId, this.sessionIdMatchingScope});
  factory _RevokeRequest.fromJson(Map<String, dynamic> json) => _$RevokeRequestFromJson(json);

@override final  RevokeRequestScope scope;
@override final  String? sessionId;
@override final  bool? sessionIdMatchingScope;

/// Create a copy of RevokeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RevokeRequestCopyWith<_RevokeRequest> get copyWith => __$RevokeRequestCopyWithImpl<_RevokeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RevokeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RevokeRequest&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.sessionIdMatchingScope, sessionIdMatchingScope) || other.sessionIdMatchingScope == sessionIdMatchingScope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,scope,sessionId,sessionIdMatchingScope);

@override
String toString() {
  return 'RevokeRequest(scope: $scope, sessionId: $sessionId, sessionIdMatchingScope: $sessionIdMatchingScope)';
}


}

/// @nodoc
abstract mixin class _$RevokeRequestCopyWith<$Res> implements $RevokeRequestCopyWith<$Res> {
  factory _$RevokeRequestCopyWith(_RevokeRequest value, $Res Function(_RevokeRequest) _then) = __$RevokeRequestCopyWithImpl;
@override @useResult
$Res call({
 RevokeRequestScope scope, String? sessionId, bool? sessionIdMatchingScope
});




}
/// @nodoc
class __$RevokeRequestCopyWithImpl<$Res>
    implements _$RevokeRequestCopyWith<$Res> {
  __$RevokeRequestCopyWithImpl(this._self, this._then);

  final _RevokeRequest _self;
  final $Res Function(_RevokeRequest) _then;

/// Create a copy of RevokeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scope = null,Object? sessionId = freezed,Object? sessionIdMatchingScope = freezed,}) {
  return _then(_RevokeRequest(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as RevokeRequestScope,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,sessionIdMatchingScope: freezed == sessionIdMatchingScope ? _self.sessionIdMatchingScope : sessionIdMatchingScope // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
