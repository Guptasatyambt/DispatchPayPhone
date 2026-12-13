// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statement_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatementEntry {

/// owed after this entry
 int? get balance; int? get credit; String? get date; int? get debit; String? get id; String? get number;/// <code>OPENING_BALANCE</code>, <code>INVOICE</code>, <code>CREDIT_NOTE</code>,.
///                 <code>ADJUSTMENT_&lt;type&gt;</code> (for example <code>ADJUSTMENT_TDS</code>),.
///                 <code>&lt;kind&gt;_RECEIPT</code> or <code>&lt;kind&gt;_RECEIPT_REVERSAL</code> (for example.
///                 <code>CASH_RECEIPT</code>, <code>CHEQUE_RECEIPT</code> on the date a cheque cleared,.
///                 <code>BANK_CREDIT_RECEIPT</code> on the credit's date); a reversal.
///                 (a receipt reversed, a cleared cheque returned, a credit unassigned) carries its.
///                 receipt's number.
 String? get type;
/// Create a copy of StatementEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatementEntryCopyWith<StatementEntry> get copyWith => _$StatementEntryCopyWithImpl<StatementEntry>(this as StatementEntry, _$identity);

  /// Serializes this StatementEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementEntry&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.date, date) || other.date == date)&&(identical(other.debit, debit) || other.debit == debit)&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,balance,credit,date,debit,id,number,type);

@override
String toString() {
  return 'StatementEntry(balance: $balance, credit: $credit, date: $date, debit: $debit, id: $id, number: $number, type: $type)';
}


}

/// @nodoc
abstract mixin class $StatementEntryCopyWith<$Res>  {
  factory $StatementEntryCopyWith(StatementEntry value, $Res Function(StatementEntry) _then) = _$StatementEntryCopyWithImpl;
@useResult
$Res call({
 int? balance, int? credit, String? date, int? debit, String? id, String? number, String? type
});




}
/// @nodoc
class _$StatementEntryCopyWithImpl<$Res>
    implements $StatementEntryCopyWith<$Res> {
  _$StatementEntryCopyWithImpl(this._self, this._then);

  final StatementEntry _self;
  final $Res Function(StatementEntry) _then;

/// Create a copy of StatementEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? balance = freezed,Object? credit = freezed,Object? date = freezed,Object? debit = freezed,Object? id = freezed,Object? number = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int?,credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,debit: freezed == debit ? _self.debit : debit // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StatementEntry].
extension StatementEntryPatterns on StatementEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatementEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatementEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatementEntry value)  $default,){
final _that = this;
switch (_that) {
case _StatementEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatementEntry value)?  $default,){
final _that = this;
switch (_that) {
case _StatementEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? balance,  int? credit,  String? date,  int? debit,  String? id,  String? number,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatementEntry() when $default != null:
return $default(_that.balance,_that.credit,_that.date,_that.debit,_that.id,_that.number,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? balance,  int? credit,  String? date,  int? debit,  String? id,  String? number,  String? type)  $default,) {final _that = this;
switch (_that) {
case _StatementEntry():
return $default(_that.balance,_that.credit,_that.date,_that.debit,_that.id,_that.number,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? balance,  int? credit,  String? date,  int? debit,  String? id,  String? number,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _StatementEntry() when $default != null:
return $default(_that.balance,_that.credit,_that.date,_that.debit,_that.id,_that.number,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatementEntry implements StatementEntry {
  const _StatementEntry({this.balance, this.credit, this.date, this.debit, this.id, this.number, this.type});
  factory _StatementEntry.fromJson(Map<String, dynamic> json) => _$StatementEntryFromJson(json);

/// owed after this entry
@override final  int? balance;
@override final  int? credit;
@override final  String? date;
@override final  int? debit;
@override final  String? id;
@override final  String? number;
/// <code>OPENING_BALANCE</code>, <code>INVOICE</code>, <code>CREDIT_NOTE</code>,.
///                 <code>ADJUSTMENT_&lt;type&gt;</code> (for example <code>ADJUSTMENT_TDS</code>),.
///                 <code>&lt;kind&gt;_RECEIPT</code> or <code>&lt;kind&gt;_RECEIPT_REVERSAL</code> (for example.
///                 <code>CASH_RECEIPT</code>, <code>CHEQUE_RECEIPT</code> on the date a cheque cleared,.
///                 <code>BANK_CREDIT_RECEIPT</code> on the credit's date); a reversal.
///                 (a receipt reversed, a cleared cheque returned, a credit unassigned) carries its.
///                 receipt's number.
@override final  String? type;

/// Create a copy of StatementEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatementEntryCopyWith<_StatementEntry> get copyWith => __$StatementEntryCopyWithImpl<_StatementEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatementEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatementEntry&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.date, date) || other.date == date)&&(identical(other.debit, debit) || other.debit == debit)&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,balance,credit,date,debit,id,number,type);

@override
String toString() {
  return 'StatementEntry(balance: $balance, credit: $credit, date: $date, debit: $debit, id: $id, number: $number, type: $type)';
}


}

/// @nodoc
abstract mixin class _$StatementEntryCopyWith<$Res> implements $StatementEntryCopyWith<$Res> {
  factory _$StatementEntryCopyWith(_StatementEntry value, $Res Function(_StatementEntry) _then) = __$StatementEntryCopyWithImpl;
@override @useResult
$Res call({
 int? balance, int? credit, String? date, int? debit, String? id, String? number, String? type
});




}
/// @nodoc
class __$StatementEntryCopyWithImpl<$Res>
    implements _$StatementEntryCopyWith<$Res> {
  __$StatementEntryCopyWithImpl(this._self, this._then);

  final _StatementEntry _self;
  final $Res Function(_StatementEntry) _then;

/// Create a copy of StatementEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? balance = freezed,Object? credit = freezed,Object? date = freezed,Object? debit = freezed,Object? id = freezed,Object? number = freezed,Object? type = freezed,}) {
  return _then(_StatementEntry(
balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int?,credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,debit: freezed == debit ? _self.debit : debit // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
