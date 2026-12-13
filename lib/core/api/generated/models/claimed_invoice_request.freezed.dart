// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'claimed_invoice_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClaimedInvoiceRequest {

/// paise of the claim meant for this invoice; omitted when not said
 int? get amount; String? get invoiceId;
/// Create a copy of ClaimedInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClaimedInvoiceRequestCopyWith<ClaimedInvoiceRequest> get copyWith => _$ClaimedInvoiceRequestCopyWithImpl<ClaimedInvoiceRequest>(this as ClaimedInvoiceRequest, _$identity);

  /// Serializes this ClaimedInvoiceRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClaimedInvoiceRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,invoiceId);

@override
String toString() {
  return 'ClaimedInvoiceRequest(amount: $amount, invoiceId: $invoiceId)';
}


}

/// @nodoc
abstract mixin class $ClaimedInvoiceRequestCopyWith<$Res>  {
  factory $ClaimedInvoiceRequestCopyWith(ClaimedInvoiceRequest value, $Res Function(ClaimedInvoiceRequest) _then) = _$ClaimedInvoiceRequestCopyWithImpl;
@useResult
$Res call({
 int? amount, String? invoiceId
});




}
/// @nodoc
class _$ClaimedInvoiceRequestCopyWithImpl<$Res>
    implements $ClaimedInvoiceRequestCopyWith<$Res> {
  _$ClaimedInvoiceRequestCopyWithImpl(this._self, this._then);

  final ClaimedInvoiceRequest _self;
  final $Res Function(ClaimedInvoiceRequest) _then;

/// Create a copy of ClaimedInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? invoiceId = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClaimedInvoiceRequest].
extension ClaimedInvoiceRequestPatterns on ClaimedInvoiceRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClaimedInvoiceRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClaimedInvoiceRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClaimedInvoiceRequest value)  $default,){
final _that = this;
switch (_that) {
case _ClaimedInvoiceRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClaimedInvoiceRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ClaimedInvoiceRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? invoiceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClaimedInvoiceRequest() when $default != null:
return $default(_that.amount,_that.invoiceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? invoiceId)  $default,) {final _that = this;
switch (_that) {
case _ClaimedInvoiceRequest():
return $default(_that.amount,_that.invoiceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? invoiceId)?  $default,) {final _that = this;
switch (_that) {
case _ClaimedInvoiceRequest() when $default != null:
return $default(_that.amount,_that.invoiceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClaimedInvoiceRequest implements ClaimedInvoiceRequest {
  const _ClaimedInvoiceRequest({this.amount, this.invoiceId});
  factory _ClaimedInvoiceRequest.fromJson(Map<String, dynamic> json) => _$ClaimedInvoiceRequestFromJson(json);

/// paise of the claim meant for this invoice; omitted when not said
@override final  int? amount;
@override final  String? invoiceId;

/// Create a copy of ClaimedInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClaimedInvoiceRequestCopyWith<_ClaimedInvoiceRequest> get copyWith => __$ClaimedInvoiceRequestCopyWithImpl<_ClaimedInvoiceRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClaimedInvoiceRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClaimedInvoiceRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,invoiceId);

@override
String toString() {
  return 'ClaimedInvoiceRequest(amount: $amount, invoiceId: $invoiceId)';
}


}

/// @nodoc
abstract mixin class _$ClaimedInvoiceRequestCopyWith<$Res> implements $ClaimedInvoiceRequestCopyWith<$Res> {
  factory _$ClaimedInvoiceRequestCopyWith(_ClaimedInvoiceRequest value, $Res Function(_ClaimedInvoiceRequest) _then) = __$ClaimedInvoiceRequestCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? invoiceId
});




}
/// @nodoc
class __$ClaimedInvoiceRequestCopyWithImpl<$Res>
    implements _$ClaimedInvoiceRequestCopyWith<$Res> {
  __$ClaimedInvoiceRequestCopyWithImpl(this._self, this._then);

  final _ClaimedInvoiceRequest _self;
  final $Res Function(_ClaimedInvoiceRequest) _then;

/// Create a copy of ClaimedInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? invoiceId = freezed,}) {
  return _then(_ClaimedInvoiceRequest(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
