// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Credit {

/// in paise; <code>null</code> when no limit has been set
 int? get creditLimit; int? get paymentTermsDays;
/// Create a copy of Credit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditCopyWith<Credit> get copyWith => _$CreditCopyWithImpl<Credit>(this as Credit, _$identity);

  /// Serializes this Credit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Credit&&(identical(other.creditLimit, creditLimit) || other.creditLimit == creditLimit)&&(identical(other.paymentTermsDays, paymentTermsDays) || other.paymentTermsDays == paymentTermsDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,creditLimit,paymentTermsDays);

@override
String toString() {
  return 'Credit(creditLimit: $creditLimit, paymentTermsDays: $paymentTermsDays)';
}


}

/// @nodoc
abstract mixin class $CreditCopyWith<$Res>  {
  factory $CreditCopyWith(Credit value, $Res Function(Credit) _then) = _$CreditCopyWithImpl;
@useResult
$Res call({
 int? creditLimit, int? paymentTermsDays
});




}
/// @nodoc
class _$CreditCopyWithImpl<$Res>
    implements $CreditCopyWith<$Res> {
  _$CreditCopyWithImpl(this._self, this._then);

  final Credit _self;
  final $Res Function(Credit) _then;

/// Create a copy of Credit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? creditLimit = freezed,Object? paymentTermsDays = freezed,}) {
  return _then(_self.copyWith(
creditLimit: freezed == creditLimit ? _self.creditLimit : creditLimit // ignore: cast_nullable_to_non_nullable
as int?,paymentTermsDays: freezed == paymentTermsDays ? _self.paymentTermsDays : paymentTermsDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Credit].
extension CreditPatterns on Credit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Credit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Credit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Credit value)  $default,){
final _that = this;
switch (_that) {
case _Credit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Credit value)?  $default,){
final _that = this;
switch (_that) {
case _Credit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? creditLimit,  int? paymentTermsDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Credit() when $default != null:
return $default(_that.creditLimit,_that.paymentTermsDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? creditLimit,  int? paymentTermsDays)  $default,) {final _that = this;
switch (_that) {
case _Credit():
return $default(_that.creditLimit,_that.paymentTermsDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? creditLimit,  int? paymentTermsDays)?  $default,) {final _that = this;
switch (_that) {
case _Credit() when $default != null:
return $default(_that.creditLimit,_that.paymentTermsDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Credit implements Credit {
  const _Credit({this.creditLimit, this.paymentTermsDays});
  factory _Credit.fromJson(Map<String, dynamic> json) => _$CreditFromJson(json);

/// in paise; <code>null</code> when no limit has been set
@override final  int? creditLimit;
@override final  int? paymentTermsDays;

/// Create a copy of Credit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditCopyWith<_Credit> get copyWith => __$CreditCopyWithImpl<_Credit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Credit&&(identical(other.creditLimit, creditLimit) || other.creditLimit == creditLimit)&&(identical(other.paymentTermsDays, paymentTermsDays) || other.paymentTermsDays == paymentTermsDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,creditLimit,paymentTermsDays);

@override
String toString() {
  return 'Credit(creditLimit: $creditLimit, paymentTermsDays: $paymentTermsDays)';
}


}

/// @nodoc
abstract mixin class _$CreditCopyWith<$Res> implements $CreditCopyWith<$Res> {
  factory _$CreditCopyWith(_Credit value, $Res Function(_Credit) _then) = __$CreditCopyWithImpl;
@override @useResult
$Res call({
 int? creditLimit, int? paymentTermsDays
});




}
/// @nodoc
class __$CreditCopyWithImpl<$Res>
    implements _$CreditCopyWith<$Res> {
  __$CreditCopyWithImpl(this._self, this._then);

  final _Credit _self;
  final $Res Function(_Credit) _then;

/// Create a copy of Credit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? creditLimit = freezed,Object? paymentTermsDays = freezed,}) {
  return _then(_Credit(
creditLimit: freezed == creditLimit ? _self.creditLimit : creditLimit // ignore: cast_nullable_to_non_nullable
as int?,paymentTermsDays: freezed == paymentTermsDays ? _self.paymentTermsDays : paymentTermsDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
