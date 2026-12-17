// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_note_line_price_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditNoteLinePriceRequest {

 String get creditNoteLineId;/// paise per the line's price unit
 int get unitPrice;
/// Create a copy of CreditNoteLinePriceRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditNoteLinePriceRequestCopyWith<CreditNoteLinePriceRequest> get copyWith => _$CreditNoteLinePriceRequestCopyWithImpl<CreditNoteLinePriceRequest>(this as CreditNoteLinePriceRequest, _$identity);

  /// Serializes this CreditNoteLinePriceRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditNoteLinePriceRequest&&(identical(other.creditNoteLineId, creditNoteLineId) || other.creditNoteLineId == creditNoteLineId)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,creditNoteLineId,unitPrice);

@override
String toString() {
  return 'CreditNoteLinePriceRequest(creditNoteLineId: $creditNoteLineId, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class $CreditNoteLinePriceRequestCopyWith<$Res>  {
  factory $CreditNoteLinePriceRequestCopyWith(CreditNoteLinePriceRequest value, $Res Function(CreditNoteLinePriceRequest) _then) = _$CreditNoteLinePriceRequestCopyWithImpl;
@useResult
$Res call({
 String creditNoteLineId, int unitPrice
});




}
/// @nodoc
class _$CreditNoteLinePriceRequestCopyWithImpl<$Res>
    implements $CreditNoteLinePriceRequestCopyWith<$Res> {
  _$CreditNoteLinePriceRequestCopyWithImpl(this._self, this._then);

  final CreditNoteLinePriceRequest _self;
  final $Res Function(CreditNoteLinePriceRequest) _then;

/// Create a copy of CreditNoteLinePriceRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? creditNoteLineId = null,Object? unitPrice = null,}) {
  return _then(_self.copyWith(
creditNoteLineId: null == creditNoteLineId ? _self.creditNoteLineId : creditNoteLineId // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditNoteLinePriceRequest].
extension CreditNoteLinePriceRequestPatterns on CreditNoteLinePriceRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditNoteLinePriceRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditNoteLinePriceRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditNoteLinePriceRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreditNoteLinePriceRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditNoteLinePriceRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreditNoteLinePriceRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String creditNoteLineId,  int unitPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditNoteLinePriceRequest() when $default != null:
return $default(_that.creditNoteLineId,_that.unitPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String creditNoteLineId,  int unitPrice)  $default,) {final _that = this;
switch (_that) {
case _CreditNoteLinePriceRequest():
return $default(_that.creditNoteLineId,_that.unitPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String creditNoteLineId,  int unitPrice)?  $default,) {final _that = this;
switch (_that) {
case _CreditNoteLinePriceRequest() when $default != null:
return $default(_that.creditNoteLineId,_that.unitPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditNoteLinePriceRequest implements CreditNoteLinePriceRequest {
  const _CreditNoteLinePriceRequest({required this.creditNoteLineId, required this.unitPrice});
  factory _CreditNoteLinePriceRequest.fromJson(Map<String, dynamic> json) => _$CreditNoteLinePriceRequestFromJson(json);

@override final  String creditNoteLineId;
/// paise per the line's price unit
@override final  int unitPrice;

/// Create a copy of CreditNoteLinePriceRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditNoteLinePriceRequestCopyWith<_CreditNoteLinePriceRequest> get copyWith => __$CreditNoteLinePriceRequestCopyWithImpl<_CreditNoteLinePriceRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditNoteLinePriceRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditNoteLinePriceRequest&&(identical(other.creditNoteLineId, creditNoteLineId) || other.creditNoteLineId == creditNoteLineId)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,creditNoteLineId,unitPrice);

@override
String toString() {
  return 'CreditNoteLinePriceRequest(creditNoteLineId: $creditNoteLineId, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class _$CreditNoteLinePriceRequestCopyWith<$Res> implements $CreditNoteLinePriceRequestCopyWith<$Res> {
  factory _$CreditNoteLinePriceRequestCopyWith(_CreditNoteLinePriceRequest value, $Res Function(_CreditNoteLinePriceRequest) _then) = __$CreditNoteLinePriceRequestCopyWithImpl;
@override @useResult
$Res call({
 String creditNoteLineId, int unitPrice
});




}
/// @nodoc
class __$CreditNoteLinePriceRequestCopyWithImpl<$Res>
    implements _$CreditNoteLinePriceRequestCopyWith<$Res> {
  __$CreditNoteLinePriceRequestCopyWithImpl(this._self, this._then);

  final _CreditNoteLinePriceRequest _self;
  final $Res Function(_CreditNoteLinePriceRequest) _then;

/// Create a copy of CreditNoteLinePriceRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? creditNoteLineId = null,Object? unitPrice = null,}) {
  return _then(_CreditNoteLinePriceRequest(
creditNoteLineId: null == creditNoteLineId ? _self.creditNoteLineId : creditNoteLineId // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
