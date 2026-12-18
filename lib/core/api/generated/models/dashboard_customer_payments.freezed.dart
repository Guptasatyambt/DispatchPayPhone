// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_customer_payments.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardCustomerPayments {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get notDue;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get receivedInPeriod;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get totalOutstanding;
/// Create a copy of DashboardCustomerPayments
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardCustomerPaymentsCopyWith<DashboardCustomerPayments> get copyWith => _$DashboardCustomerPaymentsCopyWithImpl<DashboardCustomerPayments>(this as DashboardCustomerPayments, _$identity);

  /// Serializes this DashboardCustomerPayments to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardCustomerPayments&&(identical(other.notDue, notDue) || other.notDue == notDue)&&(identical(other.receivedInPeriod, receivedInPeriod) || other.receivedInPeriod == receivedInPeriod)&&(identical(other.totalOutstanding, totalOutstanding) || other.totalOutstanding == totalOutstanding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,notDue,receivedInPeriod,totalOutstanding);

@override
String toString() {
  return 'DashboardCustomerPayments(notDue: $notDue, receivedInPeriod: $receivedInPeriod, totalOutstanding: $totalOutstanding)';
}


}

/// @nodoc
abstract mixin class $DashboardCustomerPaymentsCopyWith<$Res>  {
  factory $DashboardCustomerPaymentsCopyWith(DashboardCustomerPayments value, $Res Function(DashboardCustomerPayments) _then) = _$DashboardCustomerPaymentsCopyWithImpl;
@useResult
$Res call({
 String? notDue, String? receivedInPeriod, String? totalOutstanding
});




}
/// @nodoc
class _$DashboardCustomerPaymentsCopyWithImpl<$Res>
    implements $DashboardCustomerPaymentsCopyWith<$Res> {
  _$DashboardCustomerPaymentsCopyWithImpl(this._self, this._then);

  final DashboardCustomerPayments _self;
  final $Res Function(DashboardCustomerPayments) _then;

/// Create a copy of DashboardCustomerPayments
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notDue = freezed,Object? receivedInPeriod = freezed,Object? totalOutstanding = freezed,}) {
  return _then(_self.copyWith(
notDue: freezed == notDue ? _self.notDue : notDue // ignore: cast_nullable_to_non_nullable
as String?,receivedInPeriod: freezed == receivedInPeriod ? _self.receivedInPeriod : receivedInPeriod // ignore: cast_nullable_to_non_nullable
as String?,totalOutstanding: freezed == totalOutstanding ? _self.totalOutstanding : totalOutstanding // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardCustomerPayments].
extension DashboardCustomerPaymentsPatterns on DashboardCustomerPayments {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardCustomerPayments value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardCustomerPayments() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardCustomerPayments value)  $default,){
final _that = this;
switch (_that) {
case _DashboardCustomerPayments():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardCustomerPayments value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardCustomerPayments() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? notDue,  String? receivedInPeriod,  String? totalOutstanding)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardCustomerPayments() when $default != null:
return $default(_that.notDue,_that.receivedInPeriod,_that.totalOutstanding);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? notDue,  String? receivedInPeriod,  String? totalOutstanding)  $default,) {final _that = this;
switch (_that) {
case _DashboardCustomerPayments():
return $default(_that.notDue,_that.receivedInPeriod,_that.totalOutstanding);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? notDue,  String? receivedInPeriod,  String? totalOutstanding)?  $default,) {final _that = this;
switch (_that) {
case _DashboardCustomerPayments() when $default != null:
return $default(_that.notDue,_that.receivedInPeriod,_that.totalOutstanding);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardCustomerPayments implements DashboardCustomerPayments {
  const _DashboardCustomerPayments({this.notDue, this.receivedInPeriod, this.totalOutstanding});
  factory _DashboardCustomerPayments.fromJson(Map<String, dynamic> json) => _$DashboardCustomerPaymentsFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? notDue;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? receivedInPeriod;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? totalOutstanding;

/// Create a copy of DashboardCustomerPayments
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardCustomerPaymentsCopyWith<_DashboardCustomerPayments> get copyWith => __$DashboardCustomerPaymentsCopyWithImpl<_DashboardCustomerPayments>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardCustomerPaymentsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardCustomerPayments&&(identical(other.notDue, notDue) || other.notDue == notDue)&&(identical(other.receivedInPeriod, receivedInPeriod) || other.receivedInPeriod == receivedInPeriod)&&(identical(other.totalOutstanding, totalOutstanding) || other.totalOutstanding == totalOutstanding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,notDue,receivedInPeriod,totalOutstanding);

@override
String toString() {
  return 'DashboardCustomerPayments(notDue: $notDue, receivedInPeriod: $receivedInPeriod, totalOutstanding: $totalOutstanding)';
}


}

/// @nodoc
abstract mixin class _$DashboardCustomerPaymentsCopyWith<$Res> implements $DashboardCustomerPaymentsCopyWith<$Res> {
  factory _$DashboardCustomerPaymentsCopyWith(_DashboardCustomerPayments value, $Res Function(_DashboardCustomerPayments) _then) = __$DashboardCustomerPaymentsCopyWithImpl;
@override @useResult
$Res call({
 String? notDue, String? receivedInPeriod, String? totalOutstanding
});




}
/// @nodoc
class __$DashboardCustomerPaymentsCopyWithImpl<$Res>
    implements _$DashboardCustomerPaymentsCopyWith<$Res> {
  __$DashboardCustomerPaymentsCopyWithImpl(this._self, this._then);

  final _DashboardCustomerPayments _self;
  final $Res Function(_DashboardCustomerPayments) _then;

/// Create a copy of DashboardCustomerPayments
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notDue = freezed,Object? receivedInPeriod = freezed,Object? totalOutstanding = freezed,}) {
  return _then(_DashboardCustomerPayments(
notDue: freezed == notDue ? _self.notDue : notDue // ignore: cast_nullable_to_non_nullable
as String?,receivedInPeriod: freezed == receivedInPeriod ? _self.receivedInPeriod : receivedInPeriod // ignore: cast_nullable_to_non_nullable
as String?,totalOutstanding: freezed == totalOutstanding ? _self.totalOutstanding : totalOutstanding // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
