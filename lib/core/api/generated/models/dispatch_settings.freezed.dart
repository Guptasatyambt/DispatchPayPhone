// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchSettings {

/// a batch expiring within this many days is near expiry (default 30)
 int? get nearExpiryDays;/// days after confirmation a dispatch may be reversed; <code>null</code>: no limit
 int? get reversalWindowDays;
/// Create a copy of DispatchSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchSettingsCopyWith<DispatchSettings> get copyWith => _$DispatchSettingsCopyWithImpl<DispatchSettings>(this as DispatchSettings, _$identity);

  /// Serializes this DispatchSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchSettings&&(identical(other.nearExpiryDays, nearExpiryDays) || other.nearExpiryDays == nearExpiryDays)&&(identical(other.reversalWindowDays, reversalWindowDays) || other.reversalWindowDays == reversalWindowDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nearExpiryDays,reversalWindowDays);

@override
String toString() {
  return 'DispatchSettings(nearExpiryDays: $nearExpiryDays, reversalWindowDays: $reversalWindowDays)';
}


}

/// @nodoc
abstract mixin class $DispatchSettingsCopyWith<$Res>  {
  factory $DispatchSettingsCopyWith(DispatchSettings value, $Res Function(DispatchSettings) _then) = _$DispatchSettingsCopyWithImpl;
@useResult
$Res call({
 int? nearExpiryDays, int? reversalWindowDays
});




}
/// @nodoc
class _$DispatchSettingsCopyWithImpl<$Res>
    implements $DispatchSettingsCopyWith<$Res> {
  _$DispatchSettingsCopyWithImpl(this._self, this._then);

  final DispatchSettings _self;
  final $Res Function(DispatchSettings) _then;

/// Create a copy of DispatchSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nearExpiryDays = freezed,Object? reversalWindowDays = freezed,}) {
  return _then(_self.copyWith(
nearExpiryDays: freezed == nearExpiryDays ? _self.nearExpiryDays : nearExpiryDays // ignore: cast_nullable_to_non_nullable
as int?,reversalWindowDays: freezed == reversalWindowDays ? _self.reversalWindowDays : reversalWindowDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DispatchSettings].
extension DispatchSettingsPatterns on DispatchSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchSettings value)  $default,){
final _that = this;
switch (_that) {
case _DispatchSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchSettings value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? nearExpiryDays,  int? reversalWindowDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchSettings() when $default != null:
return $default(_that.nearExpiryDays,_that.reversalWindowDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? nearExpiryDays,  int? reversalWindowDays)  $default,) {final _that = this;
switch (_that) {
case _DispatchSettings():
return $default(_that.nearExpiryDays,_that.reversalWindowDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? nearExpiryDays,  int? reversalWindowDays)?  $default,) {final _that = this;
switch (_that) {
case _DispatchSettings() when $default != null:
return $default(_that.nearExpiryDays,_that.reversalWindowDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchSettings implements DispatchSettings {
  const _DispatchSettings({this.nearExpiryDays, this.reversalWindowDays});
  factory _DispatchSettings.fromJson(Map<String, dynamic> json) => _$DispatchSettingsFromJson(json);

/// a batch expiring within this many days is near expiry (default 30)
@override final  int? nearExpiryDays;
/// days after confirmation a dispatch may be reversed; <code>null</code>: no limit
@override final  int? reversalWindowDays;

/// Create a copy of DispatchSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchSettingsCopyWith<_DispatchSettings> get copyWith => __$DispatchSettingsCopyWithImpl<_DispatchSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchSettings&&(identical(other.nearExpiryDays, nearExpiryDays) || other.nearExpiryDays == nearExpiryDays)&&(identical(other.reversalWindowDays, reversalWindowDays) || other.reversalWindowDays == reversalWindowDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nearExpiryDays,reversalWindowDays);

@override
String toString() {
  return 'DispatchSettings(nearExpiryDays: $nearExpiryDays, reversalWindowDays: $reversalWindowDays)';
}


}

/// @nodoc
abstract mixin class _$DispatchSettingsCopyWith<$Res> implements $DispatchSettingsCopyWith<$Res> {
  factory _$DispatchSettingsCopyWith(_DispatchSettings value, $Res Function(_DispatchSettings) _then) = __$DispatchSettingsCopyWithImpl;
@override @useResult
$Res call({
 int? nearExpiryDays, int? reversalWindowDays
});




}
/// @nodoc
class __$DispatchSettingsCopyWithImpl<$Res>
    implements _$DispatchSettingsCopyWith<$Res> {
  __$DispatchSettingsCopyWithImpl(this._self, this._then);

  final _DispatchSettings _self;
  final $Res Function(_DispatchSettings) _then;

/// Create a copy of DispatchSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nearExpiryDays = freezed,Object? reversalWindowDays = freezed,}) {
  return _then(_DispatchSettings(
nearExpiryDays: freezed == nearExpiryDays ? _self.nearExpiryDays : nearExpiryDays // ignore: cast_nullable_to_non_nullable
as int?,reversalWindowDays: freezed == reversalWindowDays ? _self.reversalWindowDays : reversalWindowDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
