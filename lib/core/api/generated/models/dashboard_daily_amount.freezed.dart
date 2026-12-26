// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_daily_amount.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardDailyAmount {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get amount; String? get date;
/// Create a copy of DashboardDailyAmount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardDailyAmountCopyWith<DashboardDailyAmount> get copyWith => _$DashboardDailyAmountCopyWithImpl<DashboardDailyAmount>(this as DashboardDailyAmount, _$identity);

  /// Serializes this DashboardDailyAmount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardDailyAmount&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,date);

@override
String toString() {
  return 'DashboardDailyAmount(amount: $amount, date: $date)';
}


}

/// @nodoc
abstract mixin class $DashboardDailyAmountCopyWith<$Res>  {
  factory $DashboardDailyAmountCopyWith(DashboardDailyAmount value, $Res Function(DashboardDailyAmount) _then) = _$DashboardDailyAmountCopyWithImpl;
@useResult
$Res call({
 String? amount, String? date
});




}
/// @nodoc
class _$DashboardDailyAmountCopyWithImpl<$Res>
    implements $DashboardDailyAmountCopyWith<$Res> {
  _$DashboardDailyAmountCopyWithImpl(this._self, this._then);

  final DashboardDailyAmount _self;
  final $Res Function(DashboardDailyAmount) _then;

/// Create a copy of DashboardDailyAmount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? date = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardDailyAmount].
extension DashboardDailyAmountPatterns on DashboardDailyAmount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardDailyAmount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardDailyAmount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardDailyAmount value)  $default,){
final _that = this;
switch (_that) {
case _DashboardDailyAmount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardDailyAmount value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardDailyAmount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? amount,  String? date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardDailyAmount() when $default != null:
return $default(_that.amount,_that.date);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? amount,  String? date)  $default,) {final _that = this;
switch (_that) {
case _DashboardDailyAmount():
return $default(_that.amount,_that.date);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? amount,  String? date)?  $default,) {final _that = this;
switch (_that) {
case _DashboardDailyAmount() when $default != null:
return $default(_that.amount,_that.date);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardDailyAmount implements DashboardDailyAmount {
  const _DashboardDailyAmount({this.amount, this.date});
  factory _DashboardDailyAmount.fromJson(Map<String, dynamic> json) => _$DashboardDailyAmountFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? amount;
@override final  String? date;

/// Create a copy of DashboardDailyAmount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardDailyAmountCopyWith<_DashboardDailyAmount> get copyWith => __$DashboardDailyAmountCopyWithImpl<_DashboardDailyAmount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardDailyAmountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardDailyAmount&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,date);

@override
String toString() {
  return 'DashboardDailyAmount(amount: $amount, date: $date)';
}


}

/// @nodoc
abstract mixin class _$DashboardDailyAmountCopyWith<$Res> implements $DashboardDailyAmountCopyWith<$Res> {
  factory _$DashboardDailyAmountCopyWith(_DashboardDailyAmount value, $Res Function(_DashboardDailyAmount) _then) = __$DashboardDailyAmountCopyWithImpl;
@override @useResult
$Res call({
 String? amount, String? date
});




}
/// @nodoc
class __$DashboardDailyAmountCopyWithImpl<$Res>
    implements _$DashboardDailyAmountCopyWith<$Res> {
  __$DashboardDailyAmountCopyWithImpl(this._self, this._then);

  final _DashboardDailyAmount _self;
  final $Res Function(_DashboardDailyAmount) _then;

/// Create a copy of DashboardDailyAmount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? date = freezed,}) {
  return _then(_DashboardDailyAmount(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
