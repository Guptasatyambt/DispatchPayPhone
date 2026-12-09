// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_opening_balance_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvoiceOpeningBalanceRequest {

 int get amount; String get asOfDate;
/// Create a copy of InvoiceOpeningBalanceRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceOpeningBalanceRequestCopyWith<InvoiceOpeningBalanceRequest> get copyWith => _$InvoiceOpeningBalanceRequestCopyWithImpl<InvoiceOpeningBalanceRequest>(this as InvoiceOpeningBalanceRequest, _$identity);

  /// Serializes this InvoiceOpeningBalanceRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceOpeningBalanceRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.asOfDate, asOfDate) || other.asOfDate == asOfDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,asOfDate);

@override
String toString() {
  return 'InvoiceOpeningBalanceRequest(amount: $amount, asOfDate: $asOfDate)';
}


}

/// @nodoc
abstract mixin class $InvoiceOpeningBalanceRequestCopyWith<$Res>  {
  factory $InvoiceOpeningBalanceRequestCopyWith(InvoiceOpeningBalanceRequest value, $Res Function(InvoiceOpeningBalanceRequest) _then) = _$InvoiceOpeningBalanceRequestCopyWithImpl;
@useResult
$Res call({
 int amount, String asOfDate
});




}
/// @nodoc
class _$InvoiceOpeningBalanceRequestCopyWithImpl<$Res>
    implements $InvoiceOpeningBalanceRequestCopyWith<$Res> {
  _$InvoiceOpeningBalanceRequestCopyWithImpl(this._self, this._then);

  final InvoiceOpeningBalanceRequest _self;
  final $Res Function(InvoiceOpeningBalanceRequest) _then;

/// Create a copy of InvoiceOpeningBalanceRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? asOfDate = null,}) {
  return _then(_self.copyWith(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,asOfDate: null == asOfDate ? _self.asOfDate : asOfDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InvoiceOpeningBalanceRequest].
extension InvoiceOpeningBalanceRequestPatterns on InvoiceOpeningBalanceRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceOpeningBalanceRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceOpeningBalanceRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceOpeningBalanceRequest value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceOpeningBalanceRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceOpeningBalanceRequest value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceOpeningBalanceRequest() when $default != null:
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
case _InvoiceOpeningBalanceRequest() when $default != null:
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
case _InvoiceOpeningBalanceRequest():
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
case _InvoiceOpeningBalanceRequest() when $default != null:
return $default(_that.amount,_that.asOfDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvoiceOpeningBalanceRequest implements InvoiceOpeningBalanceRequest {
  const _InvoiceOpeningBalanceRequest({required this.amount, required this.asOfDate});
  factory _InvoiceOpeningBalanceRequest.fromJson(Map<String, dynamic> json) => _$InvoiceOpeningBalanceRequestFromJson(json);

@override final  int amount;
@override final  String asOfDate;

/// Create a copy of InvoiceOpeningBalanceRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceOpeningBalanceRequestCopyWith<_InvoiceOpeningBalanceRequest> get copyWith => __$InvoiceOpeningBalanceRequestCopyWithImpl<_InvoiceOpeningBalanceRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceOpeningBalanceRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceOpeningBalanceRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.asOfDate, asOfDate) || other.asOfDate == asOfDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,asOfDate);

@override
String toString() {
  return 'InvoiceOpeningBalanceRequest(amount: $amount, asOfDate: $asOfDate)';
}


}

/// @nodoc
abstract mixin class _$InvoiceOpeningBalanceRequestCopyWith<$Res> implements $InvoiceOpeningBalanceRequestCopyWith<$Res> {
  factory _$InvoiceOpeningBalanceRequestCopyWith(_InvoiceOpeningBalanceRequest value, $Res Function(_InvoiceOpeningBalanceRequest) _then) = __$InvoiceOpeningBalanceRequestCopyWithImpl;
@override @useResult
$Res call({
 int amount, String asOfDate
});




}
/// @nodoc
class __$InvoiceOpeningBalanceRequestCopyWithImpl<$Res>
    implements _$InvoiceOpeningBalanceRequestCopyWith<$Res> {
  __$InvoiceOpeningBalanceRequestCopyWithImpl(this._self, this._then);

  final _InvoiceOpeningBalanceRequest _self;
  final $Res Function(_InvoiceOpeningBalanceRequest) _then;

/// Create a copy of InvoiceOpeningBalanceRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? asOfDate = null,}) {
  return _then(_InvoiceOpeningBalanceRequest(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,asOfDate: null == asOfDate ? _self.asOfDate : asOfDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
