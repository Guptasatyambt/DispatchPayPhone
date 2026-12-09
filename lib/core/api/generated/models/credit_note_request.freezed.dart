// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_note_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditNoteRequest {

 int? get amount; String? get customerId;/// today when omitted
 String? get date;/// omitted: on account
 String? get invoiceId; String? get note;/// one of {@link CreditNoteReason CreditNoteReason}; <code>OTHER</code> needs a note
 String? get reason; String? get returnId;
/// Create a copy of CreditNoteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditNoteRequestCopyWith<CreditNoteRequest> get copyWith => _$CreditNoteRequestCopyWithImpl<CreditNoteRequest>(this as CreditNoteRequest, _$identity);

  /// Serializes this CreditNoteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditNoteRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.date, date) || other.date == date)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.returnId, returnId) || other.returnId == returnId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,customerId,date,invoiceId,note,reason,returnId);

@override
String toString() {
  return 'CreditNoteRequest(amount: $amount, customerId: $customerId, date: $date, invoiceId: $invoiceId, note: $note, reason: $reason, returnId: $returnId)';
}


}

/// @nodoc
abstract mixin class $CreditNoteRequestCopyWith<$Res>  {
  factory $CreditNoteRequestCopyWith(CreditNoteRequest value, $Res Function(CreditNoteRequest) _then) = _$CreditNoteRequestCopyWithImpl;
@useResult
$Res call({
 int? amount, String? customerId, String? date, String? invoiceId, String? note, String? reason, String? returnId
});




}
/// @nodoc
class _$CreditNoteRequestCopyWithImpl<$Res>
    implements $CreditNoteRequestCopyWith<$Res> {
  _$CreditNoteRequestCopyWithImpl(this._self, this._then);

  final CreditNoteRequest _self;
  final $Res Function(CreditNoteRequest) _then;

/// Create a copy of CreditNoteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? customerId = freezed,Object? date = freezed,Object? invoiceId = freezed,Object? note = freezed,Object? reason = freezed,Object? returnId = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,returnId: freezed == returnId ? _self.returnId : returnId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditNoteRequest].
extension CreditNoteRequestPatterns on CreditNoteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditNoteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditNoteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditNoteRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreditNoteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditNoteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreditNoteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? customerId,  String? date,  String? invoiceId,  String? note,  String? reason,  String? returnId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditNoteRequest() when $default != null:
return $default(_that.amount,_that.customerId,_that.date,_that.invoiceId,_that.note,_that.reason,_that.returnId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? customerId,  String? date,  String? invoiceId,  String? note,  String? reason,  String? returnId)  $default,) {final _that = this;
switch (_that) {
case _CreditNoteRequest():
return $default(_that.amount,_that.customerId,_that.date,_that.invoiceId,_that.note,_that.reason,_that.returnId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? customerId,  String? date,  String? invoiceId,  String? note,  String? reason,  String? returnId)?  $default,) {final _that = this;
switch (_that) {
case _CreditNoteRequest() when $default != null:
return $default(_that.amount,_that.customerId,_that.date,_that.invoiceId,_that.note,_that.reason,_that.returnId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditNoteRequest implements CreditNoteRequest {
  const _CreditNoteRequest({this.amount, this.customerId, this.date, this.invoiceId, this.note, this.reason, this.returnId});
  factory _CreditNoteRequest.fromJson(Map<String, dynamic> json) => _$CreditNoteRequestFromJson(json);

@override final  int? amount;
@override final  String? customerId;
/// today when omitted
@override final  String? date;
/// omitted: on account
@override final  String? invoiceId;
@override final  String? note;
/// one of {@link CreditNoteReason CreditNoteReason}; <code>OTHER</code> needs a note
@override final  String? reason;
@override final  String? returnId;

/// Create a copy of CreditNoteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditNoteRequestCopyWith<_CreditNoteRequest> get copyWith => __$CreditNoteRequestCopyWithImpl<_CreditNoteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditNoteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditNoteRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.date, date) || other.date == date)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.returnId, returnId) || other.returnId == returnId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,customerId,date,invoiceId,note,reason,returnId);

@override
String toString() {
  return 'CreditNoteRequest(amount: $amount, customerId: $customerId, date: $date, invoiceId: $invoiceId, note: $note, reason: $reason, returnId: $returnId)';
}


}

/// @nodoc
abstract mixin class _$CreditNoteRequestCopyWith<$Res> implements $CreditNoteRequestCopyWith<$Res> {
  factory _$CreditNoteRequestCopyWith(_CreditNoteRequest value, $Res Function(_CreditNoteRequest) _then) = __$CreditNoteRequestCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? customerId, String? date, String? invoiceId, String? note, String? reason, String? returnId
});




}
/// @nodoc
class __$CreditNoteRequestCopyWithImpl<$Res>
    implements _$CreditNoteRequestCopyWith<$Res> {
  __$CreditNoteRequestCopyWithImpl(this._self, this._then);

  final _CreditNoteRequest _self;
  final $Res Function(_CreditNoteRequest) _then;

/// Create a copy of CreditNoteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? customerId = freezed,Object? date = freezed,Object? invoiceId = freezed,Object? note = freezed,Object? reason = freezed,Object? returnId = freezed,}) {
  return _then(_CreditNoteRequest(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,returnId: freezed == returnId ? _self.returnId : returnId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
