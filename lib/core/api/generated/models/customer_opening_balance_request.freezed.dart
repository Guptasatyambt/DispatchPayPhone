// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_opening_balance_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerOpeningBalanceRequest {

/// paise, greater than zero
 int get amount;/// ISO date; invoices dated on or before it are covered by this balance
 String get asOfDate;
/// Create a copy of CustomerOpeningBalanceRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerOpeningBalanceRequestCopyWith<CustomerOpeningBalanceRequest> get copyWith => _$CustomerOpeningBalanceRequestCopyWithImpl<CustomerOpeningBalanceRequest>(this as CustomerOpeningBalanceRequest, _$identity);

  /// Serializes this CustomerOpeningBalanceRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerOpeningBalanceRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.asOfDate, asOfDate) || other.asOfDate == asOfDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,asOfDate);

@override
String toString() {
  return 'CustomerOpeningBalanceRequest(amount: $amount, asOfDate: $asOfDate)';
}


}

/// @nodoc
abstract mixin class $CustomerOpeningBalanceRequestCopyWith<$Res>  {
  factory $CustomerOpeningBalanceRequestCopyWith(CustomerOpeningBalanceRequest value, $Res Function(CustomerOpeningBalanceRequest) _then) = _$CustomerOpeningBalanceRequestCopyWithImpl;
@useResult
$Res call({
 int amount, String asOfDate
});




}
/// @nodoc
class _$CustomerOpeningBalanceRequestCopyWithImpl<$Res>
    implements $CustomerOpeningBalanceRequestCopyWith<$Res> {
  _$CustomerOpeningBalanceRequestCopyWithImpl(this._self, this._then);

  final CustomerOpeningBalanceRequest _self;
  final $Res Function(CustomerOpeningBalanceRequest) _then;

/// Create a copy of CustomerOpeningBalanceRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? asOfDate = null,}) {
  return _then(_self.copyWith(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,asOfDate: null == asOfDate ? _self.asOfDate : asOfDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerOpeningBalanceRequest].
extension CustomerOpeningBalanceRequestPatterns on CustomerOpeningBalanceRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerOpeningBalanceRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerOpeningBalanceRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerOpeningBalanceRequest value)  $default,){
final _that = this;
switch (_that) {
case _CustomerOpeningBalanceRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerOpeningBalanceRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerOpeningBalanceRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int amount,  String asOfDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerOpeningBalanceRequest() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int amount,  String asOfDate)  $default,) {final _that = this;
switch (_that) {
case _CustomerOpeningBalanceRequest():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int amount,  String asOfDate)?  $default,) {final _that = this;
switch (_that) {
case _CustomerOpeningBalanceRequest() when $default != null:
return $default(_that.amount,_that.asOfDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerOpeningBalanceRequest implements CustomerOpeningBalanceRequest {
  const _CustomerOpeningBalanceRequest({required this.amount, required this.asOfDate});
  factory _CustomerOpeningBalanceRequest.fromJson(Map<String, dynamic> json) => _$CustomerOpeningBalanceRequestFromJson(json);

/// paise, greater than zero
@override final  int amount;
/// ISO date; invoices dated on or before it are covered by this balance
@override final  String asOfDate;

/// Create a copy of CustomerOpeningBalanceRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerOpeningBalanceRequestCopyWith<_CustomerOpeningBalanceRequest> get copyWith => __$CustomerOpeningBalanceRequestCopyWithImpl<_CustomerOpeningBalanceRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerOpeningBalanceRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerOpeningBalanceRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.asOfDate, asOfDate) || other.asOfDate == asOfDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,asOfDate);

@override
String toString() {
  return 'CustomerOpeningBalanceRequest(amount: $amount, asOfDate: $asOfDate)';
}


}

/// @nodoc
abstract mixin class _$CustomerOpeningBalanceRequestCopyWith<$Res> implements $CustomerOpeningBalanceRequestCopyWith<$Res> {
  factory _$CustomerOpeningBalanceRequestCopyWith(_CustomerOpeningBalanceRequest value, $Res Function(_CustomerOpeningBalanceRequest) _then) = __$CustomerOpeningBalanceRequestCopyWithImpl;
@override @useResult
$Res call({
 int amount, String asOfDate
});




}
/// @nodoc
class __$CustomerOpeningBalanceRequestCopyWithImpl<$Res>
    implements _$CustomerOpeningBalanceRequestCopyWith<$Res> {
  __$CustomerOpeningBalanceRequestCopyWithImpl(this._self, this._then);

  final _CustomerOpeningBalanceRequest _self;
  final $Res Function(_CustomerOpeningBalanceRequest) _then;

/// Create a copy of CustomerOpeningBalanceRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? asOfDate = null,}) {
  return _then(_CustomerOpeningBalanceRequest(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,asOfDate: null == asOfDate ? _self.asOfDate : asOfDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
