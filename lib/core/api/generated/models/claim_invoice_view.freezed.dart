// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'claim_invoice_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClaimInvoiceView {

/// <code>null</code> when the payer did not say
 int? get amount; String? get invoiceId; String? get invoiceNumber;
/// Create a copy of ClaimInvoiceView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClaimInvoiceViewCopyWith<ClaimInvoiceView> get copyWith => _$ClaimInvoiceViewCopyWithImpl<ClaimInvoiceView>(this as ClaimInvoiceView, _$identity);

  /// Serializes this ClaimInvoiceView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClaimInvoiceView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,invoiceId,invoiceNumber);

@override
String toString() {
  return 'ClaimInvoiceView(amount: $amount, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber)';
}


}

/// @nodoc
abstract mixin class $ClaimInvoiceViewCopyWith<$Res>  {
  factory $ClaimInvoiceViewCopyWith(ClaimInvoiceView value, $Res Function(ClaimInvoiceView) _then) = _$ClaimInvoiceViewCopyWithImpl;
@useResult
$Res call({
 int? amount, String? invoiceId, String? invoiceNumber
});




}
/// @nodoc
class _$ClaimInvoiceViewCopyWithImpl<$Res>
    implements $ClaimInvoiceViewCopyWith<$Res> {
  _$ClaimInvoiceViewCopyWithImpl(this._self, this._then);

  final ClaimInvoiceView _self;
  final $Res Function(ClaimInvoiceView) _then;

/// Create a copy of ClaimInvoiceView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClaimInvoiceView].
extension ClaimInvoiceViewPatterns on ClaimInvoiceView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClaimInvoiceView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClaimInvoiceView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClaimInvoiceView value)  $default,){
final _that = this;
switch (_that) {
case _ClaimInvoiceView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClaimInvoiceView value)?  $default,){
final _that = this;
switch (_that) {
case _ClaimInvoiceView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? invoiceId,  String? invoiceNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClaimInvoiceView() when $default != null:
return $default(_that.amount,_that.invoiceId,_that.invoiceNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? invoiceId,  String? invoiceNumber)  $default,) {final _that = this;
switch (_that) {
case _ClaimInvoiceView():
return $default(_that.amount,_that.invoiceId,_that.invoiceNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? invoiceId,  String? invoiceNumber)?  $default,) {final _that = this;
switch (_that) {
case _ClaimInvoiceView() when $default != null:
return $default(_that.amount,_that.invoiceId,_that.invoiceNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClaimInvoiceView implements ClaimInvoiceView {
  const _ClaimInvoiceView({this.amount, this.invoiceId, this.invoiceNumber});
  factory _ClaimInvoiceView.fromJson(Map<String, dynamic> json) => _$ClaimInvoiceViewFromJson(json);

/// <code>null</code> when the payer did not say
@override final  int? amount;
@override final  String? invoiceId;
@override final  String? invoiceNumber;

/// Create a copy of ClaimInvoiceView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClaimInvoiceViewCopyWith<_ClaimInvoiceView> get copyWith => __$ClaimInvoiceViewCopyWithImpl<_ClaimInvoiceView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClaimInvoiceViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClaimInvoiceView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,invoiceId,invoiceNumber);

@override
String toString() {
  return 'ClaimInvoiceView(amount: $amount, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber)';
}


}

/// @nodoc
abstract mixin class _$ClaimInvoiceViewCopyWith<$Res> implements $ClaimInvoiceViewCopyWith<$Res> {
  factory _$ClaimInvoiceViewCopyWith(_ClaimInvoiceView value, $Res Function(_ClaimInvoiceView) _then) = __$ClaimInvoiceViewCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? invoiceId, String? invoiceNumber
});




}
/// @nodoc
class __$ClaimInvoiceViewCopyWithImpl<$Res>
    implements _$ClaimInvoiceViewCopyWith<$Res> {
  __$ClaimInvoiceViewCopyWithImpl(this._self, this._then);

  final _ClaimInvoiceView _self;
  final $Res Function(_ClaimInvoiceView) _then;

/// Create a copy of ClaimInvoiceView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,}) {
  return _then(_ClaimInvoiceView(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
