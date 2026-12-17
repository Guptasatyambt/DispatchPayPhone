// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aging_amounts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgingAmounts {

 int? get days1To30; int? get days31To60; int? get days61To90; int? get daysOver90; int? get notDue; int? get total;
/// Create a copy of AgingAmounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgingAmountsCopyWith<AgingAmounts> get copyWith => _$AgingAmountsCopyWithImpl<AgingAmounts>(this as AgingAmounts, _$identity);

  /// Serializes this AgingAmounts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgingAmounts&&(identical(other.days1To30, days1To30) || other.days1To30 == days1To30)&&(identical(other.days31To60, days31To60) || other.days31To60 == days31To60)&&(identical(other.days61To90, days61To90) || other.days61To90 == days61To90)&&(identical(other.daysOver90, daysOver90) || other.daysOver90 == daysOver90)&&(identical(other.notDue, notDue) || other.notDue == notDue)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,days1To30,days31To60,days61To90,daysOver90,notDue,total);

@override
String toString() {
  return 'AgingAmounts(days1To30: $days1To30, days31To60: $days31To60, days61To90: $days61To90, daysOver90: $daysOver90, notDue: $notDue, total: $total)';
}


}

/// @nodoc
abstract mixin class $AgingAmountsCopyWith<$Res>  {
  factory $AgingAmountsCopyWith(AgingAmounts value, $Res Function(AgingAmounts) _then) = _$AgingAmountsCopyWithImpl;
@useResult
$Res call({
 int? days1To30, int? days31To60, int? days61To90, int? daysOver90, int? notDue, int? total
});




}
/// @nodoc
class _$AgingAmountsCopyWithImpl<$Res>
    implements $AgingAmountsCopyWith<$Res> {
  _$AgingAmountsCopyWithImpl(this._self, this._then);

  final AgingAmounts _self;
  final $Res Function(AgingAmounts) _then;

/// Create a copy of AgingAmounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days1To30 = freezed,Object? days31To60 = freezed,Object? days61To90 = freezed,Object? daysOver90 = freezed,Object? notDue = freezed,Object? total = freezed,}) {
  return _then(_self.copyWith(
days1To30: freezed == days1To30 ? _self.days1To30 : days1To30 // ignore: cast_nullable_to_non_nullable
as int?,days31To60: freezed == days31To60 ? _self.days31To60 : days31To60 // ignore: cast_nullable_to_non_nullable
as int?,days61To90: freezed == days61To90 ? _self.days61To90 : days61To90 // ignore: cast_nullable_to_non_nullable
as int?,daysOver90: freezed == daysOver90 ? _self.daysOver90 : daysOver90 // ignore: cast_nullable_to_non_nullable
as int?,notDue: freezed == notDue ? _self.notDue : notDue // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AgingAmounts].
extension AgingAmountsPatterns on AgingAmounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgingAmounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgingAmounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgingAmounts value)  $default,){
final _that = this;
switch (_that) {
case _AgingAmounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgingAmounts value)?  $default,){
final _that = this;
switch (_that) {
case _AgingAmounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? days1To30,  int? days31To60,  int? days61To90,  int? daysOver90,  int? notDue,  int? total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgingAmounts() when $default != null:
return $default(_that.days1To30,_that.days31To60,_that.days61To90,_that.daysOver90,_that.notDue,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? days1To30,  int? days31To60,  int? days61To90,  int? daysOver90,  int? notDue,  int? total)  $default,) {final _that = this;
switch (_that) {
case _AgingAmounts():
return $default(_that.days1To30,_that.days31To60,_that.days61To90,_that.daysOver90,_that.notDue,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? days1To30,  int? days31To60,  int? days61To90,  int? daysOver90,  int? notDue,  int? total)?  $default,) {final _that = this;
switch (_that) {
case _AgingAmounts() when $default != null:
return $default(_that.days1To30,_that.days31To60,_that.days61To90,_that.daysOver90,_that.notDue,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AgingAmounts implements AgingAmounts {
  const _AgingAmounts({this.days1To30, this.days31To60, this.days61To90, this.daysOver90, this.notDue, this.total});
  factory _AgingAmounts.fromJson(Map<String, dynamic> json) => _$AgingAmountsFromJson(json);

@override final  int? days1To30;
@override final  int? days31To60;
@override final  int? days61To90;
@override final  int? daysOver90;
@override final  int? notDue;
@override final  int? total;

/// Create a copy of AgingAmounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgingAmountsCopyWith<_AgingAmounts> get copyWith => __$AgingAmountsCopyWithImpl<_AgingAmounts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AgingAmountsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgingAmounts&&(identical(other.days1To30, days1To30) || other.days1To30 == days1To30)&&(identical(other.days31To60, days31To60) || other.days31To60 == days31To60)&&(identical(other.days61To90, days61To90) || other.days61To90 == days61To90)&&(identical(other.daysOver90, daysOver90) || other.daysOver90 == daysOver90)&&(identical(other.notDue, notDue) || other.notDue == notDue)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,days1To30,days31To60,days61To90,daysOver90,notDue,total);

@override
String toString() {
  return 'AgingAmounts(days1To30: $days1To30, days31To60: $days31To60, days61To90: $days61To90, daysOver90: $daysOver90, notDue: $notDue, total: $total)';
}


}

/// @nodoc
abstract mixin class _$AgingAmountsCopyWith<$Res> implements $AgingAmountsCopyWith<$Res> {
  factory _$AgingAmountsCopyWith(_AgingAmounts value, $Res Function(_AgingAmounts) _then) = __$AgingAmountsCopyWithImpl;
@override @useResult
$Res call({
 int? days1To30, int? days31To60, int? days61To90, int? daysOver90, int? notDue, int? total
});




}
/// @nodoc
class __$AgingAmountsCopyWithImpl<$Res>
    implements _$AgingAmountsCopyWith<$Res> {
  __$AgingAmountsCopyWithImpl(this._self, this._then);

  final _AgingAmounts _self;
  final $Res Function(_AgingAmounts) _then;

/// Create a copy of AgingAmounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days1To30 = freezed,Object? days31To60 = freezed,Object? days61To90 = freezed,Object? daysOver90 = freezed,Object? notDue = freezed,Object? total = freezed,}) {
  return _then(_AgingAmounts(
days1To30: freezed == days1To30 ? _self.days1To30 : days1To30 // ignore: cast_nullable_to_non_nullable
as int?,days31To60: freezed == days31To60 ? _self.days31To60 : days31To60 // ignore: cast_nullable_to_non_nullable
as int?,days61To90: freezed == days61To90 ? _self.days61To90 : days61To90 // ignore: cast_nullable_to_non_nullable
as int?,daysOver90: freezed == daysOver90 ? _self.daysOver90 : daysOver90 // ignore: cast_nullable_to_non_nullable
as int?,notDue: freezed == notDue ? _self.notDue : notDue // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
