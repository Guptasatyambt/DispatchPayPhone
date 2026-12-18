// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_orders.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardOrders {

 int? get current; int? get previous;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get previousValue;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get value;
/// Create a copy of DashboardOrders
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardOrdersCopyWith<DashboardOrders> get copyWith => _$DashboardOrdersCopyWithImpl<DashboardOrders>(this as DashboardOrders, _$identity);

  /// Serializes this DashboardOrders to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardOrders&&(identical(other.current, current) || other.current == current)&&(identical(other.previous, previous) || other.previous == previous)&&(identical(other.previousValue, previousValue) || other.previousValue == previousValue)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,previous,previousValue,value);

@override
String toString() {
  return 'DashboardOrders(current: $current, previous: $previous, previousValue: $previousValue, value: $value)';
}


}

/// @nodoc
abstract mixin class $DashboardOrdersCopyWith<$Res>  {
  factory $DashboardOrdersCopyWith(DashboardOrders value, $Res Function(DashboardOrders) _then) = _$DashboardOrdersCopyWithImpl;
@useResult
$Res call({
 int? current, int? previous, String? previousValue, String? value
});




}
/// @nodoc
class _$DashboardOrdersCopyWithImpl<$Res>
    implements $DashboardOrdersCopyWith<$Res> {
  _$DashboardOrdersCopyWithImpl(this._self, this._then);

  final DashboardOrders _self;
  final $Res Function(DashboardOrders) _then;

/// Create a copy of DashboardOrders
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = freezed,Object? previous = freezed,Object? previousValue = freezed,Object? value = freezed,}) {
  return _then(_self.copyWith(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as int?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as int?,previousValue: freezed == previousValue ? _self.previousValue : previousValue // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardOrders].
extension DashboardOrdersPatterns on DashboardOrders {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardOrders value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardOrders() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardOrders value)  $default,){
final _that = this;
switch (_that) {
case _DashboardOrders():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardOrders value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardOrders() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? current,  int? previous,  String? previousValue,  String? value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardOrders() when $default != null:
return $default(_that.current,_that.previous,_that.previousValue,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? current,  int? previous,  String? previousValue,  String? value)  $default,) {final _that = this;
switch (_that) {
case _DashboardOrders():
return $default(_that.current,_that.previous,_that.previousValue,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? current,  int? previous,  String? previousValue,  String? value)?  $default,) {final _that = this;
switch (_that) {
case _DashboardOrders() when $default != null:
return $default(_that.current,_that.previous,_that.previousValue,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardOrders implements DashboardOrders {
  const _DashboardOrders({this.current, this.previous, this.previousValue, this.value});
  factory _DashboardOrders.fromJson(Map<String, dynamic> json) => _$DashboardOrdersFromJson(json);

@override final  int? current;
@override final  int? previous;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? previousValue;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? value;

/// Create a copy of DashboardOrders
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardOrdersCopyWith<_DashboardOrders> get copyWith => __$DashboardOrdersCopyWithImpl<_DashboardOrders>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardOrdersToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardOrders&&(identical(other.current, current) || other.current == current)&&(identical(other.previous, previous) || other.previous == previous)&&(identical(other.previousValue, previousValue) || other.previousValue == previousValue)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,previous,previousValue,value);

@override
String toString() {
  return 'DashboardOrders(current: $current, previous: $previous, previousValue: $previousValue, value: $value)';
}


}

/// @nodoc
abstract mixin class _$DashboardOrdersCopyWith<$Res> implements $DashboardOrdersCopyWith<$Res> {
  factory _$DashboardOrdersCopyWith(_DashboardOrders value, $Res Function(_DashboardOrders) _then) = __$DashboardOrdersCopyWithImpl;
@override @useResult
$Res call({
 int? current, int? previous, String? previousValue, String? value
});




}
/// @nodoc
class __$DashboardOrdersCopyWithImpl<$Res>
    implements _$DashboardOrdersCopyWith<$Res> {
  __$DashboardOrdersCopyWithImpl(this._self, this._then);

  final _DashboardOrders _self;
  final $Res Function(_DashboardOrders) _then;

/// Create a copy of DashboardOrders
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = freezed,Object? previous = freezed,Object? previousValue = freezed,Object? value = freezed,}) {
  return _then(_DashboardOrders(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as int?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as int?,previousValue: freezed == previousValue ? _self.previousValue : previousValue // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
