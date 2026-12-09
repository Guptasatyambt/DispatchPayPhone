// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_business_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateBusinessRequest {

 String get name; String? get timezone; bool? get timezoneKnown;
/// Create a copy of CreateBusinessRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateBusinessRequestCopyWith<CreateBusinessRequest> get copyWith => _$CreateBusinessRequestCopyWithImpl<CreateBusinessRequest>(this as CreateBusinessRequest, _$identity);

  /// Serializes this CreateBusinessRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateBusinessRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.timezoneKnown, timezoneKnown) || other.timezoneKnown == timezoneKnown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,timezone,timezoneKnown);

@override
String toString() {
  return 'CreateBusinessRequest(name: $name, timezone: $timezone, timezoneKnown: $timezoneKnown)';
}


}

/// @nodoc
abstract mixin class $CreateBusinessRequestCopyWith<$Res>  {
  factory $CreateBusinessRequestCopyWith(CreateBusinessRequest value, $Res Function(CreateBusinessRequest) _then) = _$CreateBusinessRequestCopyWithImpl;
@useResult
$Res call({
 String name, String? timezone, bool? timezoneKnown
});




}
/// @nodoc
class _$CreateBusinessRequestCopyWithImpl<$Res>
    implements $CreateBusinessRequestCopyWith<$Res> {
  _$CreateBusinessRequestCopyWithImpl(this._self, this._then);

  final CreateBusinessRequest _self;
  final $Res Function(CreateBusinessRequest) _then;

/// Create a copy of CreateBusinessRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? timezone = freezed,Object? timezoneKnown = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,timezoneKnown: freezed == timezoneKnown ? _self.timezoneKnown : timezoneKnown // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateBusinessRequest].
extension CreateBusinessRequestPatterns on CreateBusinessRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateBusinessRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateBusinessRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateBusinessRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateBusinessRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateBusinessRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateBusinessRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? timezone,  bool? timezoneKnown)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateBusinessRequest() when $default != null:
return $default(_that.name,_that.timezone,_that.timezoneKnown);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? timezone,  bool? timezoneKnown)  $default,) {final _that = this;
switch (_that) {
case _CreateBusinessRequest():
return $default(_that.name,_that.timezone,_that.timezoneKnown);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? timezone,  bool? timezoneKnown)?  $default,) {final _that = this;
switch (_that) {
case _CreateBusinessRequest() when $default != null:
return $default(_that.name,_that.timezone,_that.timezoneKnown);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateBusinessRequest implements CreateBusinessRequest {
  const _CreateBusinessRequest({required this.name, this.timezone, this.timezoneKnown});
  factory _CreateBusinessRequest.fromJson(Map<String, dynamic> json) => _$CreateBusinessRequestFromJson(json);

@override final  String name;
@override final  String? timezone;
@override final  bool? timezoneKnown;

/// Create a copy of CreateBusinessRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateBusinessRequestCopyWith<_CreateBusinessRequest> get copyWith => __$CreateBusinessRequestCopyWithImpl<_CreateBusinessRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateBusinessRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateBusinessRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.timezoneKnown, timezoneKnown) || other.timezoneKnown == timezoneKnown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,timezone,timezoneKnown);

@override
String toString() {
  return 'CreateBusinessRequest(name: $name, timezone: $timezone, timezoneKnown: $timezoneKnown)';
}


}

/// @nodoc
abstract mixin class _$CreateBusinessRequestCopyWith<$Res> implements $CreateBusinessRequestCopyWith<$Res> {
  factory _$CreateBusinessRequestCopyWith(_CreateBusinessRequest value, $Res Function(_CreateBusinessRequest) _then) = __$CreateBusinessRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, String? timezone, bool? timezoneKnown
});




}
/// @nodoc
class __$CreateBusinessRequestCopyWithImpl<$Res>
    implements _$CreateBusinessRequestCopyWith<$Res> {
  __$CreateBusinessRequestCopyWithImpl(this._self, this._then);

  final _CreateBusinessRequest _self;
  final $Res Function(_CreateBusinessRequest) _then;

/// Create a copy of CreateBusinessRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? timezone = freezed,Object? timezoneKnown = freezed,}) {
  return _then(_CreateBusinessRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,timezoneKnown: freezed == timezoneKnown ? _self.timezoneKnown : timezoneKnown // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
