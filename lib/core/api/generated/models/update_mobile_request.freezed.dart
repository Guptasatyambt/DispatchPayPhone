// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_mobile_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateMobileRequest {

 String get mobile;
/// Create a copy of UpdateMobileRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateMobileRequestCopyWith<UpdateMobileRequest> get copyWith => _$UpdateMobileRequestCopyWithImpl<UpdateMobileRequest>(this as UpdateMobileRequest, _$identity);

  /// Serializes this UpdateMobileRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateMobileRequest&&(identical(other.mobile, mobile) || other.mobile == mobile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mobile);

@override
String toString() {
  return 'UpdateMobileRequest(mobile: $mobile)';
}


}

/// @nodoc
abstract mixin class $UpdateMobileRequestCopyWith<$Res>  {
  factory $UpdateMobileRequestCopyWith(UpdateMobileRequest value, $Res Function(UpdateMobileRequest) _then) = _$UpdateMobileRequestCopyWithImpl;
@useResult
$Res call({
 String mobile
});




}
/// @nodoc
class _$UpdateMobileRequestCopyWithImpl<$Res>
    implements $UpdateMobileRequestCopyWith<$Res> {
  _$UpdateMobileRequestCopyWithImpl(this._self, this._then);

  final UpdateMobileRequest _self;
  final $Res Function(UpdateMobileRequest) _then;

/// Create a copy of UpdateMobileRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mobile = null,}) {
  return _then(_self.copyWith(
mobile: null == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateMobileRequest].
extension UpdateMobileRequestPatterns on UpdateMobileRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateMobileRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateMobileRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateMobileRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateMobileRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateMobileRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateMobileRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String mobile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateMobileRequest() when $default != null:
return $default(_that.mobile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String mobile)  $default,) {final _that = this;
switch (_that) {
case _UpdateMobileRequest():
return $default(_that.mobile);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String mobile)?  $default,) {final _that = this;
switch (_that) {
case _UpdateMobileRequest() when $default != null:
return $default(_that.mobile);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateMobileRequest implements UpdateMobileRequest {
  const _UpdateMobileRequest({required this.mobile});
  factory _UpdateMobileRequest.fromJson(Map<String, dynamic> json) => _$UpdateMobileRequestFromJson(json);

@override final  String mobile;

/// Create a copy of UpdateMobileRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateMobileRequestCopyWith<_UpdateMobileRequest> get copyWith => __$UpdateMobileRequestCopyWithImpl<_UpdateMobileRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateMobileRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateMobileRequest&&(identical(other.mobile, mobile) || other.mobile == mobile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mobile);

@override
String toString() {
  return 'UpdateMobileRequest(mobile: $mobile)';
}


}

/// @nodoc
abstract mixin class _$UpdateMobileRequestCopyWith<$Res> implements $UpdateMobileRequestCopyWith<$Res> {
  factory _$UpdateMobileRequestCopyWith(_UpdateMobileRequest value, $Res Function(_UpdateMobileRequest) _then) = __$UpdateMobileRequestCopyWithImpl;
@override @useResult
$Res call({
 String mobile
});




}
/// @nodoc
class __$UpdateMobileRequestCopyWithImpl<$Res>
    implements _$UpdateMobileRequestCopyWith<$Res> {
  __$UpdateMobileRequestCopyWithImpl(this._self, this._then);

  final _UpdateMobileRequest _self;
  final $Res Function(_UpdateMobileRequest) _then;

/// Create a copy of UpdateMobileRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mobile = null,}) {
  return _then(_UpdateMobileRequest(
mobile: null == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
