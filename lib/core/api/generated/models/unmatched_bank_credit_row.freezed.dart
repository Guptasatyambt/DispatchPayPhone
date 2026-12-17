// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unmatched_bank_credit_row.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnmatchedBankCreditRow {

 int? get amount; String? get id; String? get number; String? get reference; String? get status; String? get txnDate;
/// Create a copy of UnmatchedBankCreditRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnmatchedBankCreditRowCopyWith<UnmatchedBankCreditRow> get copyWith => _$UnmatchedBankCreditRowCopyWithImpl<UnmatchedBankCreditRow>(this as UnmatchedBankCreditRow, _$identity);

  /// Serializes this UnmatchedBankCreditRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnmatchedBankCreditRow&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.status, status) || other.status == status)&&(identical(other.txnDate, txnDate) || other.txnDate == txnDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,id,number,reference,status,txnDate);

@override
String toString() {
  return 'UnmatchedBankCreditRow(amount: $amount, id: $id, number: $number, reference: $reference, status: $status, txnDate: $txnDate)';
}


}

/// @nodoc
abstract mixin class $UnmatchedBankCreditRowCopyWith<$Res>  {
  factory $UnmatchedBankCreditRowCopyWith(UnmatchedBankCreditRow value, $Res Function(UnmatchedBankCreditRow) _then) = _$UnmatchedBankCreditRowCopyWithImpl;
@useResult
$Res call({
 int? amount, String? id, String? number, String? reference, String? status, String? txnDate
});




}
/// @nodoc
class _$UnmatchedBankCreditRowCopyWithImpl<$Res>
    implements $UnmatchedBankCreditRowCopyWith<$Res> {
  _$UnmatchedBankCreditRowCopyWithImpl(this._self, this._then);

  final UnmatchedBankCreditRow _self;
  final $Res Function(UnmatchedBankCreditRow) _then;

/// Create a copy of UnmatchedBankCreditRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? id = freezed,Object? number = freezed,Object? reference = freezed,Object? status = freezed,Object? txnDate = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,txnDate: freezed == txnDate ? _self.txnDate : txnDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UnmatchedBankCreditRow].
extension UnmatchedBankCreditRowPatterns on UnmatchedBankCreditRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnmatchedBankCreditRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnmatchedBankCreditRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnmatchedBankCreditRow value)  $default,){
final _that = this;
switch (_that) {
case _UnmatchedBankCreditRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnmatchedBankCreditRow value)?  $default,){
final _that = this;
switch (_that) {
case _UnmatchedBankCreditRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? id,  String? number,  String? reference,  String? status,  String? txnDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnmatchedBankCreditRow() when $default != null:
return $default(_that.amount,_that.id,_that.number,_that.reference,_that.status,_that.txnDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? id,  String? number,  String? reference,  String? status,  String? txnDate)  $default,) {final _that = this;
switch (_that) {
case _UnmatchedBankCreditRow():
return $default(_that.amount,_that.id,_that.number,_that.reference,_that.status,_that.txnDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? id,  String? number,  String? reference,  String? status,  String? txnDate)?  $default,) {final _that = this;
switch (_that) {
case _UnmatchedBankCreditRow() when $default != null:
return $default(_that.amount,_that.id,_that.number,_that.reference,_that.status,_that.txnDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnmatchedBankCreditRow implements UnmatchedBankCreditRow {
  const _UnmatchedBankCreditRow({this.amount, this.id, this.number, this.reference, this.status, this.txnDate});
  factory _UnmatchedBankCreditRow.fromJson(Map<String, dynamic> json) => _$UnmatchedBankCreditRowFromJson(json);

@override final  int? amount;
@override final  String? id;
@override final  String? number;
@override final  String? reference;
@override final  String? status;
@override final  String? txnDate;

/// Create a copy of UnmatchedBankCreditRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnmatchedBankCreditRowCopyWith<_UnmatchedBankCreditRow> get copyWith => __$UnmatchedBankCreditRowCopyWithImpl<_UnmatchedBankCreditRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnmatchedBankCreditRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnmatchedBankCreditRow&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.status, status) || other.status == status)&&(identical(other.txnDate, txnDate) || other.txnDate == txnDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,id,number,reference,status,txnDate);

@override
String toString() {
  return 'UnmatchedBankCreditRow(amount: $amount, id: $id, number: $number, reference: $reference, status: $status, txnDate: $txnDate)';
}


}

/// @nodoc
abstract mixin class _$UnmatchedBankCreditRowCopyWith<$Res> implements $UnmatchedBankCreditRowCopyWith<$Res> {
  factory _$UnmatchedBankCreditRowCopyWith(_UnmatchedBankCreditRow value, $Res Function(_UnmatchedBankCreditRow) _then) = __$UnmatchedBankCreditRowCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? id, String? number, String? reference, String? status, String? txnDate
});




}
/// @nodoc
class __$UnmatchedBankCreditRowCopyWithImpl<$Res>
    implements _$UnmatchedBankCreditRowCopyWith<$Res> {
  __$UnmatchedBankCreditRowCopyWithImpl(this._self, this._then);

  final _UnmatchedBankCreditRow _self;
  final $Res Function(_UnmatchedBankCreditRow) _then;

/// Create a copy of UnmatchedBankCreditRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? id = freezed,Object? number = freezed,Object? reference = freezed,Object? status = freezed,Object? txnDate = freezed,}) {
  return _then(_UnmatchedBankCreditRow(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,txnDate: freezed == txnDate ? _self.txnDate : txnDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
