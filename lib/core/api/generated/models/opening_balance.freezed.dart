// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'opening_balance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpeningBalance {

/// paise owed, greater than zero
 int? get amount; String? get asOfDate;
/// Create a copy of OpeningBalance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpeningBalanceCopyWith<OpeningBalance> get copyWith => _$OpeningBalanceCopyWithImpl<OpeningBalance>(this as OpeningBalance, _$identity);

  /// Serializes this OpeningBalance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpeningBalance&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.asOfDate, asOfDate) || other.asOfDate == asOfDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,asOfDate);

@override
String toString() {
  return 'OpeningBalance(amount: $amount, asOfDate: $asOfDate)';
}


}

/// @nodoc
abstract mixin class $OpeningBalanceCopyWith<$Res>  {
  factory $OpeningBalanceCopyWith(OpeningBalance value, $Res Function(OpeningBalance) _then) = _$OpeningBalanceCopyWithImpl;
@useResult
$Res call({
 int? amount, String? asOfDate
});




}
/// @nodoc
class _$OpeningBalanceCopyWithImpl<$Res>
    implements $OpeningBalanceCopyWith<$Res> {
  _$OpeningBalanceCopyWithImpl(this._self, this._then);

  final OpeningBalance _self;
  final $Res Function(OpeningBalance) _then;

/// Create a copy of OpeningBalance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? asOfDate = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,asOfDate: freezed == asOfDate ? _self.asOfDate : asOfDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OpeningBalance].
extension OpeningBalancePatterns on OpeningBalance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpeningBalance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpeningBalance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpeningBalance value)  $default,){
final _that = this;
switch (_that) {
case _OpeningBalance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpeningBalance value)?  $default,){
final _that = this;
switch (_that) {
case _OpeningBalance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? asOfDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpeningBalance() when $default != null:
return $default(_that.amount,_that.asOfDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? asOfDate)  $default,) {final _that = this;
switch (_that) {
case _OpeningBalance():
return $default(_that.amount,_that.asOfDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? asOfDate)?  $default,) {final _that = this;
switch (_that) {
case _OpeningBalance() when $default != null:
return $default(_that.amount,_that.asOfDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpeningBalance implements OpeningBalance {
  const _OpeningBalance({this.amount, this.asOfDate});
  factory _OpeningBalance.fromJson(Map<String, dynamic> json) => _$OpeningBalanceFromJson(json);

/// paise owed, greater than zero
@override final  int? amount;
@override final  String? asOfDate;

/// Create a copy of OpeningBalance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpeningBalanceCopyWith<_OpeningBalance> get copyWith => __$OpeningBalanceCopyWithImpl<_OpeningBalance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpeningBalanceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpeningBalance&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.asOfDate, asOfDate) || other.asOfDate == asOfDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,asOfDate);

@override
String toString() {
  return 'OpeningBalance(amount: $amount, asOfDate: $asOfDate)';
}


}

/// @nodoc
abstract mixin class _$OpeningBalanceCopyWith<$Res> implements $OpeningBalanceCopyWith<$Res> {
  factory _$OpeningBalanceCopyWith(_OpeningBalance value, $Res Function(_OpeningBalance) _then) = __$OpeningBalanceCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? asOfDate
});




}
/// @nodoc
class __$OpeningBalanceCopyWithImpl<$Res>
    implements _$OpeningBalanceCopyWith<$Res> {
  __$OpeningBalanceCopyWithImpl(this._self, this._then);

  final _OpeningBalance _self;
  final $Res Function(_OpeningBalance) _then;

/// Create a copy of OpeningBalance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? asOfDate = freezed,}) {
  return _then(_OpeningBalance(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,asOfDate: freezed == asOfDate ? _self.asOfDate : asOfDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
