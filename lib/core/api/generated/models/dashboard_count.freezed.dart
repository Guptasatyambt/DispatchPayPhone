// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_count.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardCount {

 int? get current; int? get previous;
/// Create a copy of DashboardCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardCountCopyWith<DashboardCount> get copyWith => _$DashboardCountCopyWithImpl<DashboardCount>(this as DashboardCount, _$identity);

  /// Serializes this DashboardCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardCount&&(identical(other.current, current) || other.current == current)&&(identical(other.previous, previous) || other.previous == previous));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,previous);

@override
String toString() {
  return 'DashboardCount(current: $current, previous: $previous)';
}


}

/// @nodoc
abstract mixin class $DashboardCountCopyWith<$Res>  {
  factory $DashboardCountCopyWith(DashboardCount value, $Res Function(DashboardCount) _then) = _$DashboardCountCopyWithImpl;
@useResult
$Res call({
 int? current, int? previous
});




}
/// @nodoc
class _$DashboardCountCopyWithImpl<$Res>
    implements $DashboardCountCopyWith<$Res> {
  _$DashboardCountCopyWithImpl(this._self, this._then);

  final DashboardCount _self;
  final $Res Function(DashboardCount) _then;

/// Create a copy of DashboardCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = freezed,Object? previous = freezed,}) {
  return _then(_self.copyWith(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as int?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardCount].
extension DashboardCountPatterns on DashboardCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardCount value)  $default,){
final _that = this;
switch (_that) {
case _DashboardCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardCount value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? current,  int? previous)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardCount() when $default != null:
return $default(_that.current,_that.previous);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? current,  int? previous)  $default,) {final _that = this;
switch (_that) {
case _DashboardCount():
return $default(_that.current,_that.previous);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? current,  int? previous)?  $default,) {final _that = this;
switch (_that) {
case _DashboardCount() when $default != null:
return $default(_that.current,_that.previous);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardCount implements DashboardCount {
  const _DashboardCount({this.current, this.previous});
  factory _DashboardCount.fromJson(Map<String, dynamic> json) => _$DashboardCountFromJson(json);

@override final  int? current;
@override final  int? previous;

/// Create a copy of DashboardCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardCountCopyWith<_DashboardCount> get copyWith => __$DashboardCountCopyWithImpl<_DashboardCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardCountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardCount&&(identical(other.current, current) || other.current == current)&&(identical(other.previous, previous) || other.previous == previous));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,previous);

@override
String toString() {
  return 'DashboardCount(current: $current, previous: $previous)';
}


}

/// @nodoc
abstract mixin class _$DashboardCountCopyWith<$Res> implements $DashboardCountCopyWith<$Res> {
  factory _$DashboardCountCopyWith(_DashboardCount value, $Res Function(_DashboardCount) _then) = __$DashboardCountCopyWithImpl;
@override @useResult
$Res call({
 int? current, int? previous
});




}
/// @nodoc
class __$DashboardCountCopyWithImpl<$Res>
    implements _$DashboardCountCopyWith<$Res> {
  __$DashboardCountCopyWithImpl(this._self, this._then);

  final _DashboardCount _self;
  final $Res Function(_DashboardCount) _then;

/// Create a copy of DashboardCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = freezed,Object? previous = freezed,}) {
  return _then(_DashboardCount(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as int?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
