// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'permissions_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PermissionsResponse {

 String? get businessId; GodownScope? get godownScope; String? get membershipId; List<PermissionsResponsePermissions>? get permissions; PermissionsResponseRole? get role;
/// Create a copy of PermissionsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PermissionsResponseCopyWith<PermissionsResponse> get copyWith => _$PermissionsResponseCopyWithImpl<PermissionsResponse>(this as PermissionsResponse, _$identity);

  /// Serializes this PermissionsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionsResponse&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.godownScope, godownScope) || other.godownScope == godownScope)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&const DeepCollectionEquality().equals(other.permissions, permissions)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessId,godownScope,membershipId,const DeepCollectionEquality().hash(permissions),role);

@override
String toString() {
  return 'PermissionsResponse(businessId: $businessId, godownScope: $godownScope, membershipId: $membershipId, permissions: $permissions, role: $role)';
}


}

/// @nodoc
abstract mixin class $PermissionsResponseCopyWith<$Res>  {
  factory $PermissionsResponseCopyWith(PermissionsResponse value, $Res Function(PermissionsResponse) _then) = _$PermissionsResponseCopyWithImpl;
@useResult
$Res call({
 String? businessId, GodownScope? godownScope, String? membershipId, List<PermissionsResponsePermissions>? permissions, PermissionsResponseRole? role
});


$GodownScopeCopyWith<$Res>? get godownScope;

}
/// @nodoc
class _$PermissionsResponseCopyWithImpl<$Res>
    implements $PermissionsResponseCopyWith<$Res> {
  _$PermissionsResponseCopyWithImpl(this._self, this._then);

  final PermissionsResponse _self;
  final $Res Function(PermissionsResponse) _then;

/// Create a copy of PermissionsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? businessId = freezed,Object? godownScope = freezed,Object? membershipId = freezed,Object? permissions = freezed,Object? role = freezed,}) {
  return _then(_self.copyWith(
businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,godownScope: freezed == godownScope ? _self.godownScope : godownScope // ignore: cast_nullable_to_non_nullable
as GodownScope?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<PermissionsResponsePermissions>?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as PermissionsResponseRole?,
  ));
}
/// Create a copy of PermissionsResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GodownScopeCopyWith<$Res>? get godownScope {
    if (_self.godownScope == null) {
    return null;
  }

  return $GodownScopeCopyWith<$Res>(_self.godownScope!, (value) {
    return _then(_self.copyWith(godownScope: value));
  });
}
}


/// Adds pattern-matching-related methods to [PermissionsResponse].
extension PermissionsResponsePatterns on PermissionsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PermissionsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PermissionsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PermissionsResponse value)  $default,){
final _that = this;
switch (_that) {
case _PermissionsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PermissionsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PermissionsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? businessId,  GodownScope? godownScope,  String? membershipId,  List<PermissionsResponsePermissions>? permissions,  PermissionsResponseRole? role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PermissionsResponse() when $default != null:
return $default(_that.businessId,_that.godownScope,_that.membershipId,_that.permissions,_that.role);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? businessId,  GodownScope? godownScope,  String? membershipId,  List<PermissionsResponsePermissions>? permissions,  PermissionsResponseRole? role)  $default,) {final _that = this;
switch (_that) {
case _PermissionsResponse():
return $default(_that.businessId,_that.godownScope,_that.membershipId,_that.permissions,_that.role);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? businessId,  GodownScope? godownScope,  String? membershipId,  List<PermissionsResponsePermissions>? permissions,  PermissionsResponseRole? role)?  $default,) {final _that = this;
switch (_that) {
case _PermissionsResponse() when $default != null:
return $default(_that.businessId,_that.godownScope,_that.membershipId,_that.permissions,_that.role);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PermissionsResponse implements PermissionsResponse {
  const _PermissionsResponse({this.businessId, this.godownScope, this.membershipId, final  List<PermissionsResponsePermissions>? permissions, this.role}): _permissions = permissions;
  factory _PermissionsResponse.fromJson(Map<String, dynamic> json) => _$PermissionsResponseFromJson(json);

@override final  String? businessId;
@override final  GodownScope? godownScope;
@override final  String? membershipId;
 final  List<PermissionsResponsePermissions>? _permissions;
@override List<PermissionsResponsePermissions>? get permissions {
  final value = _permissions;
  if (value == null) return null;
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  PermissionsResponseRole? role;

/// Create a copy of PermissionsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PermissionsResponseCopyWith<_PermissionsResponse> get copyWith => __$PermissionsResponseCopyWithImpl<_PermissionsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PermissionsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PermissionsResponse&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.godownScope, godownScope) || other.godownScope == godownScope)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessId,godownScope,membershipId,const DeepCollectionEquality().hash(_permissions),role);

@override
String toString() {
  return 'PermissionsResponse(businessId: $businessId, godownScope: $godownScope, membershipId: $membershipId, permissions: $permissions, role: $role)';
}


}

/// @nodoc
abstract mixin class _$PermissionsResponseCopyWith<$Res> implements $PermissionsResponseCopyWith<$Res> {
  factory _$PermissionsResponseCopyWith(_PermissionsResponse value, $Res Function(_PermissionsResponse) _then) = __$PermissionsResponseCopyWithImpl;
@override @useResult
$Res call({
 String? businessId, GodownScope? godownScope, String? membershipId, List<PermissionsResponsePermissions>? permissions, PermissionsResponseRole? role
});


@override $GodownScopeCopyWith<$Res>? get godownScope;

}
/// @nodoc
class __$PermissionsResponseCopyWithImpl<$Res>
    implements _$PermissionsResponseCopyWith<$Res> {
  __$PermissionsResponseCopyWithImpl(this._self, this._then);

  final _PermissionsResponse _self;
  final $Res Function(_PermissionsResponse) _then;

/// Create a copy of PermissionsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? businessId = freezed,Object? godownScope = freezed,Object? membershipId = freezed,Object? permissions = freezed,Object? role = freezed,}) {
  return _then(_PermissionsResponse(
businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,godownScope: freezed == godownScope ? _self.godownScope : godownScope // ignore: cast_nullable_to_non_nullable
as GodownScope?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,permissions: freezed == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<PermissionsResponsePermissions>?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as PermissionsResponseRole?,
  ));
}

/// Create a copy of PermissionsResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GodownScopeCopyWith<$Res>? get godownScope {
    if (_self.godownScope == null) {
    return null;
  }

  return $GodownScopeCopyWith<$Res>(_self.godownScope!, (value) {
    return _then(_self.copyWith(godownScope: value));
  });
}
}

// dart format on
