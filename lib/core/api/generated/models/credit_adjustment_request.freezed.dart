// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_adjustment_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditAdjustmentRequest {

 int? get amount;/// today when omitted
 String? get date; String? get invoiceId; String? get note;/// one of {@link AdjustmentType AdjustmentType}; <code>WRITE_OFF</code> needs a note
 String? get type;
/// Create a copy of CreditAdjustmentRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditAdjustmentRequestCopyWith<CreditAdjustmentRequest> get copyWith => _$CreditAdjustmentRequestCopyWithImpl<CreditAdjustmentRequest>(this as CreditAdjustmentRequest, _$identity);

  /// Serializes this CreditAdjustmentRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditAdjustmentRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.note, note) || other.note == note)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,date,invoiceId,note,type);

@override
String toString() {
  return 'CreditAdjustmentRequest(amount: $amount, date: $date, invoiceId: $invoiceId, note: $note, type: $type)';
}


}

/// @nodoc
abstract mixin class $CreditAdjustmentRequestCopyWith<$Res>  {
  factory $CreditAdjustmentRequestCopyWith(CreditAdjustmentRequest value, $Res Function(CreditAdjustmentRequest) _then) = _$CreditAdjustmentRequestCopyWithImpl;
@useResult
$Res call({
 int? amount, String? date, String? invoiceId, String? note, String? type
});




}
/// @nodoc
class _$CreditAdjustmentRequestCopyWithImpl<$Res>
    implements $CreditAdjustmentRequestCopyWith<$Res> {
  _$CreditAdjustmentRequestCopyWithImpl(this._self, this._then);

  final CreditAdjustmentRequest _self;
  final $Res Function(CreditAdjustmentRequest) _then;

/// Create a copy of CreditAdjustmentRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? date = freezed,Object? invoiceId = freezed,Object? note = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditAdjustmentRequest].
extension CreditAdjustmentRequestPatterns on CreditAdjustmentRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditAdjustmentRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditAdjustmentRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditAdjustmentRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreditAdjustmentRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditAdjustmentRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreditAdjustmentRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? date,  String? invoiceId,  String? note,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditAdjustmentRequest() when $default != null:
return $default(_that.amount,_that.date,_that.invoiceId,_that.note,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? date,  String? invoiceId,  String? note,  String? type)  $default,) {final _that = this;
switch (_that) {
case _CreditAdjustmentRequest():
return $default(_that.amount,_that.date,_that.invoiceId,_that.note,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? date,  String? invoiceId,  String? note,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _CreditAdjustmentRequest() when $default != null:
return $default(_that.amount,_that.date,_that.invoiceId,_that.note,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditAdjustmentRequest implements CreditAdjustmentRequest {
  const _CreditAdjustmentRequest({this.amount, this.date, this.invoiceId, this.note, this.type});
  factory _CreditAdjustmentRequest.fromJson(Map<String, dynamic> json) => _$CreditAdjustmentRequestFromJson(json);

@override final  int? amount;
/// today when omitted
@override final  String? date;
@override final  String? invoiceId;
@override final  String? note;
/// one of {@link AdjustmentType AdjustmentType}; <code>WRITE_OFF</code> needs a note
@override final  String? type;

/// Create a copy of CreditAdjustmentRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditAdjustmentRequestCopyWith<_CreditAdjustmentRequest> get copyWith => __$CreditAdjustmentRequestCopyWithImpl<_CreditAdjustmentRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditAdjustmentRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditAdjustmentRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.note, note) || other.note == note)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,date,invoiceId,note,type);

@override
String toString() {
  return 'CreditAdjustmentRequest(amount: $amount, date: $date, invoiceId: $invoiceId, note: $note, type: $type)';
}


}

/// @nodoc
abstract mixin class _$CreditAdjustmentRequestCopyWith<$Res> implements $CreditAdjustmentRequestCopyWith<$Res> {
  factory _$CreditAdjustmentRequestCopyWith(_CreditAdjustmentRequest value, $Res Function(_CreditAdjustmentRequest) _then) = __$CreditAdjustmentRequestCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? date, String? invoiceId, String? note, String? type
});




}
/// @nodoc
class __$CreditAdjustmentRequestCopyWithImpl<$Res>
    implements _$CreditAdjustmentRequestCopyWith<$Res> {
  __$CreditAdjustmentRequestCopyWithImpl(this._self, this._then);

  final _CreditAdjustmentRequest _self;
  final $Res Function(_CreditAdjustmentRequest) _then;

/// Create a copy of CreditAdjustmentRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? date = freezed,Object? invoiceId = freezed,Object? note = freezed,Object? type = freezed,}) {
  return _then(_CreditAdjustmentRequest(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
