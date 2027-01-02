// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'near_expiry_totals.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NearExpiryTotals {

 int? get expiredBatches; int? get expiredValue; int? get nearExpiryBatches; int? get nearExpiryValue;
/// Create a copy of NearExpiryTotals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NearExpiryTotalsCopyWith<NearExpiryTotals> get copyWith => _$NearExpiryTotalsCopyWithImpl<NearExpiryTotals>(this as NearExpiryTotals, _$identity);

  /// Serializes this NearExpiryTotals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NearExpiryTotals&&(identical(other.expiredBatches, expiredBatches) || other.expiredBatches == expiredBatches)&&(identical(other.expiredValue, expiredValue) || other.expiredValue == expiredValue)&&(identical(other.nearExpiryBatches, nearExpiryBatches) || other.nearExpiryBatches == nearExpiryBatches)&&(identical(other.nearExpiryValue, nearExpiryValue) || other.nearExpiryValue == nearExpiryValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expiredBatches,expiredValue,nearExpiryBatches,nearExpiryValue);

@override
String toString() {
  return 'NearExpiryTotals(expiredBatches: $expiredBatches, expiredValue: $expiredValue, nearExpiryBatches: $nearExpiryBatches, nearExpiryValue: $nearExpiryValue)';
}


}

/// @nodoc
abstract mixin class $NearExpiryTotalsCopyWith<$Res>  {
  factory $NearExpiryTotalsCopyWith(NearExpiryTotals value, $Res Function(NearExpiryTotals) _then) = _$NearExpiryTotalsCopyWithImpl;
@useResult
$Res call({
 int? expiredBatches, int? expiredValue, int? nearExpiryBatches, int? nearExpiryValue
});




}
/// @nodoc
class _$NearExpiryTotalsCopyWithImpl<$Res>
    implements $NearExpiryTotalsCopyWith<$Res> {
  _$NearExpiryTotalsCopyWithImpl(this._self, this._then);

  final NearExpiryTotals _self;
  final $Res Function(NearExpiryTotals) _then;

/// Create a copy of NearExpiryTotals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expiredBatches = freezed,Object? expiredValue = freezed,Object? nearExpiryBatches = freezed,Object? nearExpiryValue = freezed,}) {
  return _then(_self.copyWith(
expiredBatches: freezed == expiredBatches ? _self.expiredBatches : expiredBatches // ignore: cast_nullable_to_non_nullable
as int?,expiredValue: freezed == expiredValue ? _self.expiredValue : expiredValue // ignore: cast_nullable_to_non_nullable
as int?,nearExpiryBatches: freezed == nearExpiryBatches ? _self.nearExpiryBatches : nearExpiryBatches // ignore: cast_nullable_to_non_nullable
as int?,nearExpiryValue: freezed == nearExpiryValue ? _self.nearExpiryValue : nearExpiryValue // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [NearExpiryTotals].
extension NearExpiryTotalsPatterns on NearExpiryTotals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NearExpiryTotals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NearExpiryTotals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NearExpiryTotals value)  $default,){
final _that = this;
switch (_that) {
case _NearExpiryTotals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NearExpiryTotals value)?  $default,){
final _that = this;
switch (_that) {
case _NearExpiryTotals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? expiredBatches,  int? expiredValue,  int? nearExpiryBatches,  int? nearExpiryValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NearExpiryTotals() when $default != null:
return $default(_that.expiredBatches,_that.expiredValue,_that.nearExpiryBatches,_that.nearExpiryValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? expiredBatches,  int? expiredValue,  int? nearExpiryBatches,  int? nearExpiryValue)  $default,) {final _that = this;
switch (_that) {
case _NearExpiryTotals():
return $default(_that.expiredBatches,_that.expiredValue,_that.nearExpiryBatches,_that.nearExpiryValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? expiredBatches,  int? expiredValue,  int? nearExpiryBatches,  int? nearExpiryValue)?  $default,) {final _that = this;
switch (_that) {
case _NearExpiryTotals() when $default != null:
return $default(_that.expiredBatches,_that.expiredValue,_that.nearExpiryBatches,_that.nearExpiryValue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NearExpiryTotals implements NearExpiryTotals {
  const _NearExpiryTotals({this.expiredBatches, this.expiredValue, this.nearExpiryBatches, this.nearExpiryValue});
  factory _NearExpiryTotals.fromJson(Map<String, dynamic> json) => _$NearExpiryTotalsFromJson(json);

@override final  int? expiredBatches;
@override final  int? expiredValue;
@override final  int? nearExpiryBatches;
@override final  int? nearExpiryValue;

/// Create a copy of NearExpiryTotals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NearExpiryTotalsCopyWith<_NearExpiryTotals> get copyWith => __$NearExpiryTotalsCopyWithImpl<_NearExpiryTotals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NearExpiryTotalsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NearExpiryTotals&&(identical(other.expiredBatches, expiredBatches) || other.expiredBatches == expiredBatches)&&(identical(other.expiredValue, expiredValue) || other.expiredValue == expiredValue)&&(identical(other.nearExpiryBatches, nearExpiryBatches) || other.nearExpiryBatches == nearExpiryBatches)&&(identical(other.nearExpiryValue, nearExpiryValue) || other.nearExpiryValue == nearExpiryValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expiredBatches,expiredValue,nearExpiryBatches,nearExpiryValue);

@override
String toString() {
  return 'NearExpiryTotals(expiredBatches: $expiredBatches, expiredValue: $expiredValue, nearExpiryBatches: $nearExpiryBatches, nearExpiryValue: $nearExpiryValue)';
}


}

/// @nodoc
abstract mixin class _$NearExpiryTotalsCopyWith<$Res> implements $NearExpiryTotalsCopyWith<$Res> {
  factory _$NearExpiryTotalsCopyWith(_NearExpiryTotals value, $Res Function(_NearExpiryTotals) _then) = __$NearExpiryTotalsCopyWithImpl;
@override @useResult
$Res call({
 int? expiredBatches, int? expiredValue, int? nearExpiryBatches, int? nearExpiryValue
});




}
/// @nodoc
class __$NearExpiryTotalsCopyWithImpl<$Res>
    implements _$NearExpiryTotalsCopyWith<$Res> {
  __$NearExpiryTotalsCopyWithImpl(this._self, this._then);

  final _NearExpiryTotals _self;
  final $Res Function(_NearExpiryTotals) _then;

/// Create a copy of NearExpiryTotals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expiredBatches = freezed,Object? expiredValue = freezed,Object? nearExpiryBatches = freezed,Object? nearExpiryValue = freezed,}) {
  return _then(_NearExpiryTotals(
expiredBatches: freezed == expiredBatches ? _self.expiredBatches : expiredBatches // ignore: cast_nullable_to_non_nullable
as int?,expiredValue: freezed == expiredValue ? _self.expiredValue : expiredValue // ignore: cast_nullable_to_non_nullable
as int?,nearExpiryBatches: freezed == nearExpiryBatches ? _self.nearExpiryBatches : nearExpiryBatches // ignore: cast_nullable_to_non_nullable
as int?,nearExpiryValue: freezed == nearExpiryValue ? _self.nearExpiryValue : nearExpiryValue // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
