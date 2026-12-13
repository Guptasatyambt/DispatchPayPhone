// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cheque_receipt_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChequeReceiptRequest {

 int? get amount; String? get bankName; String? get branch;/// the date on the cheque, like 2026-12-01; may be in the future (post-dated)
 String? get chequeDate;/// the 6 digits printed on the cheque
 String? get chequeNumber;/// a submitted CHEQUE claim of the customer this answers
 String? get claimId; String? get customerId; String? get note;/// the date received; today when omitted
 String? get receivedOn;
/// Create a copy of ChequeReceiptRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChequeReceiptRequestCopyWith<ChequeReceiptRequest> get copyWith => _$ChequeReceiptRequestCopyWithImpl<ChequeReceiptRequest>(this as ChequeReceiptRequest, _$identity);

  /// Serializes this ChequeReceiptRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChequeReceiptRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.chequeDate, chequeDate) || other.chequeDate == chequeDate)&&(identical(other.chequeNumber, chequeNumber) || other.chequeNumber == chequeNumber)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.note, note) || other.note == note)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,bankName,branch,chequeDate,chequeNumber,claimId,customerId,note,receivedOn);

@override
String toString() {
  return 'ChequeReceiptRequest(amount: $amount, bankName: $bankName, branch: $branch, chequeDate: $chequeDate, chequeNumber: $chequeNumber, claimId: $claimId, customerId: $customerId, note: $note, receivedOn: $receivedOn)';
}


}

/// @nodoc
abstract mixin class $ChequeReceiptRequestCopyWith<$Res>  {
  factory $ChequeReceiptRequestCopyWith(ChequeReceiptRequest value, $Res Function(ChequeReceiptRequest) _then) = _$ChequeReceiptRequestCopyWithImpl;
@useResult
$Res call({
 int? amount, String? bankName, String? branch, String? chequeDate, String? chequeNumber, String? claimId, String? customerId, String? note, String? receivedOn
});




}
/// @nodoc
class _$ChequeReceiptRequestCopyWithImpl<$Res>
    implements $ChequeReceiptRequestCopyWith<$Res> {
  _$ChequeReceiptRequestCopyWithImpl(this._self, this._then);

  final ChequeReceiptRequest _self;
  final $Res Function(ChequeReceiptRequest) _then;

/// Create a copy of ChequeReceiptRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? bankName = freezed,Object? branch = freezed,Object? chequeDate = freezed,Object? chequeNumber = freezed,Object? claimId = freezed,Object? customerId = freezed,Object? note = freezed,Object? receivedOn = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,chequeDate: freezed == chequeDate ? _self.chequeDate : chequeDate // ignore: cast_nullable_to_non_nullable
as String?,chequeNumber: freezed == chequeNumber ? _self.chequeNumber : chequeNumber // ignore: cast_nullable_to_non_nullable
as String?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChequeReceiptRequest].
extension ChequeReceiptRequestPatterns on ChequeReceiptRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChequeReceiptRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChequeReceiptRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChequeReceiptRequest value)  $default,){
final _that = this;
switch (_that) {
case _ChequeReceiptRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChequeReceiptRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ChequeReceiptRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? bankName,  String? branch,  String? chequeDate,  String? chequeNumber,  String? claimId,  String? customerId,  String? note,  String? receivedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChequeReceiptRequest() when $default != null:
return $default(_that.amount,_that.bankName,_that.branch,_that.chequeDate,_that.chequeNumber,_that.claimId,_that.customerId,_that.note,_that.receivedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? bankName,  String? branch,  String? chequeDate,  String? chequeNumber,  String? claimId,  String? customerId,  String? note,  String? receivedOn)  $default,) {final _that = this;
switch (_that) {
case _ChequeReceiptRequest():
return $default(_that.amount,_that.bankName,_that.branch,_that.chequeDate,_that.chequeNumber,_that.claimId,_that.customerId,_that.note,_that.receivedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? bankName,  String? branch,  String? chequeDate,  String? chequeNumber,  String? claimId,  String? customerId,  String? note,  String? receivedOn)?  $default,) {final _that = this;
switch (_that) {
case _ChequeReceiptRequest() when $default != null:
return $default(_that.amount,_that.bankName,_that.branch,_that.chequeDate,_that.chequeNumber,_that.claimId,_that.customerId,_that.note,_that.receivedOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChequeReceiptRequest implements ChequeReceiptRequest {
  const _ChequeReceiptRequest({this.amount, this.bankName, this.branch, this.chequeDate, this.chequeNumber, this.claimId, this.customerId, this.note, this.receivedOn});
  factory _ChequeReceiptRequest.fromJson(Map<String, dynamic> json) => _$ChequeReceiptRequestFromJson(json);

@override final  int? amount;
@override final  String? bankName;
@override final  String? branch;
/// the date on the cheque, like 2026-12-01; may be in the future (post-dated)
@override final  String? chequeDate;
/// the 6 digits printed on the cheque
@override final  String? chequeNumber;
/// a submitted CHEQUE claim of the customer this answers
@override final  String? claimId;
@override final  String? customerId;
@override final  String? note;
/// the date received; today when omitted
@override final  String? receivedOn;

/// Create a copy of ChequeReceiptRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChequeReceiptRequestCopyWith<_ChequeReceiptRequest> get copyWith => __$ChequeReceiptRequestCopyWithImpl<_ChequeReceiptRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChequeReceiptRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChequeReceiptRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.chequeDate, chequeDate) || other.chequeDate == chequeDate)&&(identical(other.chequeNumber, chequeNumber) || other.chequeNumber == chequeNumber)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.note, note) || other.note == note)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,bankName,branch,chequeDate,chequeNumber,claimId,customerId,note,receivedOn);

@override
String toString() {
  return 'ChequeReceiptRequest(amount: $amount, bankName: $bankName, branch: $branch, chequeDate: $chequeDate, chequeNumber: $chequeNumber, claimId: $claimId, customerId: $customerId, note: $note, receivedOn: $receivedOn)';
}


}

/// @nodoc
abstract mixin class _$ChequeReceiptRequestCopyWith<$Res> implements $ChequeReceiptRequestCopyWith<$Res> {
  factory _$ChequeReceiptRequestCopyWith(_ChequeReceiptRequest value, $Res Function(_ChequeReceiptRequest) _then) = __$ChequeReceiptRequestCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? bankName, String? branch, String? chequeDate, String? chequeNumber, String? claimId, String? customerId, String? note, String? receivedOn
});




}
/// @nodoc
class __$ChequeReceiptRequestCopyWithImpl<$Res>
    implements _$ChequeReceiptRequestCopyWith<$Res> {
  __$ChequeReceiptRequestCopyWithImpl(this._self, this._then);

  final _ChequeReceiptRequest _self;
  final $Res Function(_ChequeReceiptRequest) _then;

/// Create a copy of ChequeReceiptRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? bankName = freezed,Object? branch = freezed,Object? chequeDate = freezed,Object? chequeNumber = freezed,Object? claimId = freezed,Object? customerId = freezed,Object? note = freezed,Object? receivedOn = freezed,}) {
  return _then(_ChequeReceiptRequest(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,chequeDate: freezed == chequeDate ? _self.chequeDate : chequeDate // ignore: cast_nullable_to_non_nullable
as String?,chequeNumber: freezed == chequeNumber ? _self.chequeNumber : chequeNumber // ignore: cast_nullable_to_non_nullable
as String?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
