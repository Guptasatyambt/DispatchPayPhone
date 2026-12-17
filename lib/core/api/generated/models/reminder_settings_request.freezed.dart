// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_settings_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReminderSettingsRequest {

 String? get quietEnd;/// e.g. <code>21:00</code>; @param quietEnd e.g. <code>09:00</code> (business time zone)
 String? get quietStart;
/// Create a copy of ReminderSettingsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReminderSettingsRequestCopyWith<ReminderSettingsRequest> get copyWith => _$ReminderSettingsRequestCopyWithImpl<ReminderSettingsRequest>(this as ReminderSettingsRequest, _$identity);

  /// Serializes this ReminderSettingsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReminderSettingsRequest&&(identical(other.quietEnd, quietEnd) || other.quietEnd == quietEnd)&&(identical(other.quietStart, quietStart) || other.quietStart == quietStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quietEnd,quietStart);

@override
String toString() {
  return 'ReminderSettingsRequest(quietEnd: $quietEnd, quietStart: $quietStart)';
}


}

/// @nodoc
abstract mixin class $ReminderSettingsRequestCopyWith<$Res>  {
  factory $ReminderSettingsRequestCopyWith(ReminderSettingsRequest value, $Res Function(ReminderSettingsRequest) _then) = _$ReminderSettingsRequestCopyWithImpl;
@useResult
$Res call({
 String? quietEnd, String? quietStart
});




}
/// @nodoc
class _$ReminderSettingsRequestCopyWithImpl<$Res>
    implements $ReminderSettingsRequestCopyWith<$Res> {
  _$ReminderSettingsRequestCopyWithImpl(this._self, this._then);

  final ReminderSettingsRequest _self;
  final $Res Function(ReminderSettingsRequest) _then;

/// Create a copy of ReminderSettingsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quietEnd = freezed,Object? quietStart = freezed,}) {
  return _then(_self.copyWith(
quietEnd: freezed == quietEnd ? _self.quietEnd : quietEnd // ignore: cast_nullable_to_non_nullable
as String?,quietStart: freezed == quietStart ? _self.quietStart : quietStart // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReminderSettingsRequest].
extension ReminderSettingsRequestPatterns on ReminderSettingsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReminderSettingsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReminderSettingsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReminderSettingsRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReminderSettingsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReminderSettingsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReminderSettingsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? quietEnd,  String? quietStart)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReminderSettingsRequest() when $default != null:
return $default(_that.quietEnd,_that.quietStart);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? quietEnd,  String? quietStart)  $default,) {final _that = this;
switch (_that) {
case _ReminderSettingsRequest():
return $default(_that.quietEnd,_that.quietStart);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? quietEnd,  String? quietStart)?  $default,) {final _that = this;
switch (_that) {
case _ReminderSettingsRequest() when $default != null:
return $default(_that.quietEnd,_that.quietStart);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReminderSettingsRequest implements ReminderSettingsRequest {
  const _ReminderSettingsRequest({this.quietEnd, this.quietStart});
  factory _ReminderSettingsRequest.fromJson(Map<String, dynamic> json) => _$ReminderSettingsRequestFromJson(json);

@override final  String? quietEnd;
/// e.g. <code>21:00</code>; @param quietEnd e.g. <code>09:00</code> (business time zone)
@override final  String? quietStart;

/// Create a copy of ReminderSettingsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReminderSettingsRequestCopyWith<_ReminderSettingsRequest> get copyWith => __$ReminderSettingsRequestCopyWithImpl<_ReminderSettingsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReminderSettingsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReminderSettingsRequest&&(identical(other.quietEnd, quietEnd) || other.quietEnd == quietEnd)&&(identical(other.quietStart, quietStart) || other.quietStart == quietStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quietEnd,quietStart);

@override
String toString() {
  return 'ReminderSettingsRequest(quietEnd: $quietEnd, quietStart: $quietStart)';
}


}

/// @nodoc
abstract mixin class _$ReminderSettingsRequestCopyWith<$Res> implements $ReminderSettingsRequestCopyWith<$Res> {
  factory _$ReminderSettingsRequestCopyWith(_ReminderSettingsRequest value, $Res Function(_ReminderSettingsRequest) _then) = __$ReminderSettingsRequestCopyWithImpl;
@override @useResult
$Res call({
 String? quietEnd, String? quietStart
});




}
/// @nodoc
class __$ReminderSettingsRequestCopyWithImpl<$Res>
    implements _$ReminderSettingsRequestCopyWith<$Res> {
  __$ReminderSettingsRequestCopyWithImpl(this._self, this._then);

  final _ReminderSettingsRequest _self;
  final $Res Function(_ReminderSettingsRequest) _then;

/// Create a copy of ReminderSettingsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quietEnd = freezed,Object? quietStart = freezed,}) {
  return _then(_ReminderSettingsRequest(
quietEnd: freezed == quietEnd ? _self.quietEnd : quietEnd // ignore: cast_nullable_to_non_nullable
as String?,quietStart: freezed == quietStart ? _self.quietStart : quietStart // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
