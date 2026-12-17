// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unmatched_payment_row.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnmatchedPaymentRow {

 int? get amount; String? get customerId; String? get customerName; String? get id; String? get kind; String? get number; String? get receivedOn; int? get unappliedAmount;
/// Create a copy of UnmatchedPaymentRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnmatchedPaymentRowCopyWith<UnmatchedPaymentRow> get copyWith => _$UnmatchedPaymentRowCopyWithImpl<UnmatchedPaymentRow>(this as UnmatchedPaymentRow, _$identity);

  /// Serializes this UnmatchedPaymentRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnmatchedPaymentRow&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,customerId,customerName,id,kind,number,receivedOn,unappliedAmount);

@override
String toString() {
  return 'UnmatchedPaymentRow(amount: $amount, customerId: $customerId, customerName: $customerName, id: $id, kind: $kind, number: $number, receivedOn: $receivedOn, unappliedAmount: $unappliedAmount)';
}


}

/// @nodoc
abstract mixin class $UnmatchedPaymentRowCopyWith<$Res>  {
  factory $UnmatchedPaymentRowCopyWith(UnmatchedPaymentRow value, $Res Function(UnmatchedPaymentRow) _then) = _$UnmatchedPaymentRowCopyWithImpl;
@useResult
$Res call({
 int? amount, String? customerId, String? customerName, String? id, String? kind, String? number, String? receivedOn, int? unappliedAmount
});




}
/// @nodoc
class _$UnmatchedPaymentRowCopyWithImpl<$Res>
    implements $UnmatchedPaymentRowCopyWith<$Res> {
  _$UnmatchedPaymentRowCopyWithImpl(this._self, this._then);

  final UnmatchedPaymentRow _self;
  final $Res Function(UnmatchedPaymentRow) _then;

/// Create a copy of UnmatchedPaymentRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? id = freezed,Object? kind = freezed,Object? number = freezed,Object? receivedOn = freezed,Object? unappliedAmount = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [UnmatchedPaymentRow].
extension UnmatchedPaymentRowPatterns on UnmatchedPaymentRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnmatchedPaymentRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnmatchedPaymentRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnmatchedPaymentRow value)  $default,){
final _that = this;
switch (_that) {
case _UnmatchedPaymentRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnmatchedPaymentRow value)?  $default,){
final _that = this;
switch (_that) {
case _UnmatchedPaymentRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? customerId,  String? customerName,  String? id,  String? kind,  String? number,  String? receivedOn,  int? unappliedAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnmatchedPaymentRow() when $default != null:
return $default(_that.amount,_that.customerId,_that.customerName,_that.id,_that.kind,_that.number,_that.receivedOn,_that.unappliedAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? customerId,  String? customerName,  String? id,  String? kind,  String? number,  String? receivedOn,  int? unappliedAmount)  $default,) {final _that = this;
switch (_that) {
case _UnmatchedPaymentRow():
return $default(_that.amount,_that.customerId,_that.customerName,_that.id,_that.kind,_that.number,_that.receivedOn,_that.unappliedAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? customerId,  String? customerName,  String? id,  String? kind,  String? number,  String? receivedOn,  int? unappliedAmount)?  $default,) {final _that = this;
switch (_that) {
case _UnmatchedPaymentRow() when $default != null:
return $default(_that.amount,_that.customerId,_that.customerName,_that.id,_that.kind,_that.number,_that.receivedOn,_that.unappliedAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnmatchedPaymentRow implements UnmatchedPaymentRow {
  const _UnmatchedPaymentRow({this.amount, this.customerId, this.customerName, this.id, this.kind, this.number, this.receivedOn, this.unappliedAmount});
  factory _UnmatchedPaymentRow.fromJson(Map<String, dynamic> json) => _$UnmatchedPaymentRowFromJson(json);

@override final  int? amount;
@override final  String? customerId;
@override final  String? customerName;
@override final  String? id;
@override final  String? kind;
@override final  String? number;
@override final  String? receivedOn;
@override final  int? unappliedAmount;

/// Create a copy of UnmatchedPaymentRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnmatchedPaymentRowCopyWith<_UnmatchedPaymentRow> get copyWith => __$UnmatchedPaymentRowCopyWithImpl<_UnmatchedPaymentRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnmatchedPaymentRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnmatchedPaymentRow&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn)&&(identical(other.unappliedAmount, unappliedAmount) || other.unappliedAmount == unappliedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,customerId,customerName,id,kind,number,receivedOn,unappliedAmount);

@override
String toString() {
  return 'UnmatchedPaymentRow(amount: $amount, customerId: $customerId, customerName: $customerName, id: $id, kind: $kind, number: $number, receivedOn: $receivedOn, unappliedAmount: $unappliedAmount)';
}


}

/// @nodoc
abstract mixin class _$UnmatchedPaymentRowCopyWith<$Res> implements $UnmatchedPaymentRowCopyWith<$Res> {
  factory _$UnmatchedPaymentRowCopyWith(_UnmatchedPaymentRow value, $Res Function(_UnmatchedPaymentRow) _then) = __$UnmatchedPaymentRowCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? customerId, String? customerName, String? id, String? kind, String? number, String? receivedOn, int? unappliedAmount
});




}
/// @nodoc
class __$UnmatchedPaymentRowCopyWithImpl<$Res>
    implements _$UnmatchedPaymentRowCopyWith<$Res> {
  __$UnmatchedPaymentRowCopyWithImpl(this._self, this._then);

  final _UnmatchedPaymentRow _self;
  final $Res Function(_UnmatchedPaymentRow) _then;

/// Create a copy of UnmatchedPaymentRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? id = freezed,Object? kind = freezed,Object? number = freezed,Object? receivedOn = freezed,Object? unappliedAmount = freezed,}) {
  return _then(_UnmatchedPaymentRow(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,unappliedAmount: freezed == unappliedAmount ? _self.unappliedAmount : unappliedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
