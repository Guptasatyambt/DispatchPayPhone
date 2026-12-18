// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_received.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardReceived {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get current; List<DashboardDailyAmount>? get daily;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get previous;
/// Create a copy of DashboardReceived
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardReceivedCopyWith<DashboardReceived> get copyWith => _$DashboardReceivedCopyWithImpl<DashboardReceived>(this as DashboardReceived, _$identity);

  /// Serializes this DashboardReceived to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardReceived&&(identical(other.current, current) || other.current == current)&&const DeepCollectionEquality().equals(other.daily, daily)&&(identical(other.previous, previous) || other.previous == previous));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,const DeepCollectionEquality().hash(daily),previous);

@override
String toString() {
  return 'DashboardReceived(current: $current, daily: $daily, previous: $previous)';
}


}

/// @nodoc
abstract mixin class $DashboardReceivedCopyWith<$Res>  {
  factory $DashboardReceivedCopyWith(DashboardReceived value, $Res Function(DashboardReceived) _then) = _$DashboardReceivedCopyWithImpl;
@useResult
$Res call({
 String? current, List<DashboardDailyAmount>? daily, String? previous
});




}
/// @nodoc
class _$DashboardReceivedCopyWithImpl<$Res>
    implements $DashboardReceivedCopyWith<$Res> {
  _$DashboardReceivedCopyWithImpl(this._self, this._then);

  final DashboardReceived _self;
  final $Res Function(DashboardReceived) _then;

/// Create a copy of DashboardReceived
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = freezed,Object? daily = freezed,Object? previous = freezed,}) {
  return _then(_self.copyWith(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as String?,daily: freezed == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as List<DashboardDailyAmount>?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardReceived].
extension DashboardReceivedPatterns on DashboardReceived {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardReceived value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardReceived() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardReceived value)  $default,){
final _that = this;
switch (_that) {
case _DashboardReceived():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardReceived value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardReceived() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? current,  List<DashboardDailyAmount>? daily,  String? previous)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardReceived() when $default != null:
return $default(_that.current,_that.daily,_that.previous);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? current,  List<DashboardDailyAmount>? daily,  String? previous)  $default,) {final _that = this;
switch (_that) {
case _DashboardReceived():
return $default(_that.current,_that.daily,_that.previous);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? current,  List<DashboardDailyAmount>? daily,  String? previous)?  $default,) {final _that = this;
switch (_that) {
case _DashboardReceived() when $default != null:
return $default(_that.current,_that.daily,_that.previous);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardReceived implements DashboardReceived {
  const _DashboardReceived({this.current, final  List<DashboardDailyAmount>? daily, this.previous}): _daily = daily;
  factory _DashboardReceived.fromJson(Map<String, dynamic> json) => _$DashboardReceivedFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? current;
 final  List<DashboardDailyAmount>? _daily;
@override List<DashboardDailyAmount>? get daily {
  final value = _daily;
  if (value == null) return null;
  if (_daily is EqualUnmodifiableListView) return _daily;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? previous;

/// Create a copy of DashboardReceived
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardReceivedCopyWith<_DashboardReceived> get copyWith => __$DashboardReceivedCopyWithImpl<_DashboardReceived>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardReceivedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardReceived&&(identical(other.current, current) || other.current == current)&&const DeepCollectionEquality().equals(other._daily, _daily)&&(identical(other.previous, previous) || other.previous == previous));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,const DeepCollectionEquality().hash(_daily),previous);

@override
String toString() {
  return 'DashboardReceived(current: $current, daily: $daily, previous: $previous)';
}


}

/// @nodoc
abstract mixin class _$DashboardReceivedCopyWith<$Res> implements $DashboardReceivedCopyWith<$Res> {
  factory _$DashboardReceivedCopyWith(_DashboardReceived value, $Res Function(_DashboardReceived) _then) = __$DashboardReceivedCopyWithImpl;
@override @useResult
$Res call({
 String? current, List<DashboardDailyAmount>? daily, String? previous
});




}
/// @nodoc
class __$DashboardReceivedCopyWithImpl<$Res>
    implements _$DashboardReceivedCopyWith<$Res> {
  __$DashboardReceivedCopyWithImpl(this._self, this._then);

  final _DashboardReceived _self;
  final $Res Function(_DashboardReceived) _then;

/// Create a copy of DashboardReceived
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = freezed,Object? daily = freezed,Object? previous = freezed,}) {
  return _then(_DashboardReceived(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as String?,daily: freezed == daily ? _self._daily : daily // ignore: cast_nullable_to_non_nullable
as List<DashboardDailyAmount>?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
