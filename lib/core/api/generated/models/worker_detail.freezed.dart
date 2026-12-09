// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'worker_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkerDetail {

 String? get email; GodownScope? get godownScope; DateTime? get joinedAt; String? get membershipId; String? get mobile; List<WorkerDetailPermissions>? get permissions; String? get status;/// authorization version; send it back to change this worker's access
 int? get version;
/// Create a copy of WorkerDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkerDetailCopyWith<WorkerDetail> get copyWith => _$WorkerDetailCopyWithImpl<WorkerDetail>(this as WorkerDetail, _$identity);

  /// Serializes this WorkerDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkerDetail&&(identical(other.email, email) || other.email == email)&&(identical(other.godownScope, godownScope) || other.godownScope == godownScope)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&const DeepCollectionEquality().equals(other.permissions, permissions)&&(identical(other.status, status) || other.status == status)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,godownScope,joinedAt,membershipId,mobile,const DeepCollectionEquality().hash(permissions),status,version);

@override
String toString() {
  return 'WorkerDetail(email: $email, godownScope: $godownScope, joinedAt: $joinedAt, membershipId: $membershipId, mobile: $mobile, permissions: $permissions, status: $status, version: $version)';
}


}

/// @nodoc
abstract mixin class $WorkerDetailCopyWith<$Res>  {
  factory $WorkerDetailCopyWith(WorkerDetail value, $Res Function(WorkerDetail) _then) = _$WorkerDetailCopyWithImpl;
@useResult
$Res call({
 String? email, GodownScope? godownScope, DateTime? joinedAt, String? membershipId, String? mobile, List<WorkerDetailPermissions>? permissions, String? status, int? version
});


$GodownScopeCopyWith<$Res>? get godownScope;

}
/// @nodoc
class _$WorkerDetailCopyWithImpl<$Res>
    implements $WorkerDetailCopyWith<$Res> {
  _$WorkerDetailCopyWithImpl(this._self, this._then);

  final WorkerDetail _self;
  final $Res Function(WorkerDetail) _then;

/// Create a copy of WorkerDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = freezed,Object? godownScope = freezed,Object? joinedAt = freezed,Object? membershipId = freezed,Object? mobile = freezed,Object? permissions = freezed,Object? status = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,godownScope: freezed == godownScope ? _self.godownScope : godownScope // ignore: cast_nullable_to_non_nullable
as GodownScope?,joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<WorkerDetailPermissions>?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of WorkerDetail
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


/// Adds pattern-matching-related methods to [WorkerDetail].
extension WorkerDetailPatterns on WorkerDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkerDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkerDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkerDetail value)  $default,){
final _that = this;
switch (_that) {
case _WorkerDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkerDetail value)?  $default,){
final _that = this;
switch (_that) {
case _WorkerDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? email,  GodownScope? godownScope,  DateTime? joinedAt,  String? membershipId,  String? mobile,  List<WorkerDetailPermissions>? permissions,  String? status,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkerDetail() when $default != null:
return $default(_that.email,_that.godownScope,_that.joinedAt,_that.membershipId,_that.mobile,_that.permissions,_that.status,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? email,  GodownScope? godownScope,  DateTime? joinedAt,  String? membershipId,  String? mobile,  List<WorkerDetailPermissions>? permissions,  String? status,  int? version)  $default,) {final _that = this;
switch (_that) {
case _WorkerDetail():
return $default(_that.email,_that.godownScope,_that.joinedAt,_that.membershipId,_that.mobile,_that.permissions,_that.status,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? email,  GodownScope? godownScope,  DateTime? joinedAt,  String? membershipId,  String? mobile,  List<WorkerDetailPermissions>? permissions,  String? status,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _WorkerDetail() when $default != null:
return $default(_that.email,_that.godownScope,_that.joinedAt,_that.membershipId,_that.mobile,_that.permissions,_that.status,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkerDetail implements WorkerDetail {
  const _WorkerDetail({this.email, this.godownScope, this.joinedAt, this.membershipId, this.mobile, final  List<WorkerDetailPermissions>? permissions, this.status, this.version}): _permissions = permissions;
  factory _WorkerDetail.fromJson(Map<String, dynamic> json) => _$WorkerDetailFromJson(json);

@override final  String? email;
@override final  GodownScope? godownScope;
@override final  DateTime? joinedAt;
@override final  String? membershipId;
@override final  String? mobile;
 final  List<WorkerDetailPermissions>? _permissions;
@override List<WorkerDetailPermissions>? get permissions {
  final value = _permissions;
  if (value == null) return null;
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? status;
/// authorization version; send it back to change this worker's access
@override final  int? version;

/// Create a copy of WorkerDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkerDetailCopyWith<_WorkerDetail> get copyWith => __$WorkerDetailCopyWithImpl<_WorkerDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkerDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkerDetail&&(identical(other.email, email) || other.email == email)&&(identical(other.godownScope, godownScope) || other.godownScope == godownScope)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.status, status) || other.status == status)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,godownScope,joinedAt,membershipId,mobile,const DeepCollectionEquality().hash(_permissions),status,version);

@override
String toString() {
  return 'WorkerDetail(email: $email, godownScope: $godownScope, joinedAt: $joinedAt, membershipId: $membershipId, mobile: $mobile, permissions: $permissions, status: $status, version: $version)';
}


}

/// @nodoc
abstract mixin class _$WorkerDetailCopyWith<$Res> implements $WorkerDetailCopyWith<$Res> {
  factory _$WorkerDetailCopyWith(_WorkerDetail value, $Res Function(_WorkerDetail) _then) = __$WorkerDetailCopyWithImpl;
@override @useResult
$Res call({
 String? email, GodownScope? godownScope, DateTime? joinedAt, String? membershipId, String? mobile, List<WorkerDetailPermissions>? permissions, String? status, int? version
});


@override $GodownScopeCopyWith<$Res>? get godownScope;

}
/// @nodoc
class __$WorkerDetailCopyWithImpl<$Res>
    implements _$WorkerDetailCopyWith<$Res> {
  __$WorkerDetailCopyWithImpl(this._self, this._then);

  final _WorkerDetail _self;
  final $Res Function(_WorkerDetail) _then;

/// Create a copy of WorkerDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = freezed,Object? godownScope = freezed,Object? joinedAt = freezed,Object? membershipId = freezed,Object? mobile = freezed,Object? permissions = freezed,Object? status = freezed,Object? version = freezed,}) {
  return _then(_WorkerDetail(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,godownScope: freezed == godownScope ? _self.godownScope : godownScope // ignore: cast_nullable_to_non_nullable
as GodownScope?,joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,permissions: freezed == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<WorkerDetailPermissions>?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of WorkerDetail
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
