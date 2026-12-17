// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unmatched_claim_row.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnmatchedClaimRow {

 int? get amount; String? get customerId; String? get customerName; String? get id; String? get method; String? get number; String? get paidOn; String? get reference;
/// Create a copy of UnmatchedClaimRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnmatchedClaimRowCopyWith<UnmatchedClaimRow> get copyWith => _$UnmatchedClaimRowCopyWithImpl<UnmatchedClaimRow>(this as UnmatchedClaimRow, _$identity);

  /// Serializes this UnmatchedClaimRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnmatchedClaimRow&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.id, id) || other.id == id)&&(identical(other.method, method) || other.method == method)&&(identical(other.number, number) || other.number == number)&&(identical(other.paidOn, paidOn) || other.paidOn == paidOn)&&(identical(other.reference, reference) || other.reference == reference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,customerId,customerName,id,method,number,paidOn,reference);

@override
String toString() {
  return 'UnmatchedClaimRow(amount: $amount, customerId: $customerId, customerName: $customerName, id: $id, method: $method, number: $number, paidOn: $paidOn, reference: $reference)';
}


}

/// @nodoc
abstract mixin class $UnmatchedClaimRowCopyWith<$Res>  {
  factory $UnmatchedClaimRowCopyWith(UnmatchedClaimRow value, $Res Function(UnmatchedClaimRow) _then) = _$UnmatchedClaimRowCopyWithImpl;
@useResult
$Res call({
 int? amount, String? customerId, String? customerName, String? id, String? method, String? number, String? paidOn, String? reference
});




}
/// @nodoc
class _$UnmatchedClaimRowCopyWithImpl<$Res>
    implements $UnmatchedClaimRowCopyWith<$Res> {
  _$UnmatchedClaimRowCopyWithImpl(this._self, this._then);

  final UnmatchedClaimRow _self;
  final $Res Function(UnmatchedClaimRow) _then;

/// Create a copy of UnmatchedClaimRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? id = freezed,Object? method = freezed,Object? number = freezed,Object? paidOn = freezed,Object? reference = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paidOn: freezed == paidOn ? _self.paidOn : paidOn // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UnmatchedClaimRow].
extension UnmatchedClaimRowPatterns on UnmatchedClaimRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnmatchedClaimRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnmatchedClaimRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnmatchedClaimRow value)  $default,){
final _that = this;
switch (_that) {
case _UnmatchedClaimRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnmatchedClaimRow value)?  $default,){
final _that = this;
switch (_that) {
case _UnmatchedClaimRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? customerId,  String? customerName,  String? id,  String? method,  String? number,  String? paidOn,  String? reference)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnmatchedClaimRow() when $default != null:
return $default(_that.amount,_that.customerId,_that.customerName,_that.id,_that.method,_that.number,_that.paidOn,_that.reference);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? customerId,  String? customerName,  String? id,  String? method,  String? number,  String? paidOn,  String? reference)  $default,) {final _that = this;
switch (_that) {
case _UnmatchedClaimRow():
return $default(_that.amount,_that.customerId,_that.customerName,_that.id,_that.method,_that.number,_that.paidOn,_that.reference);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? customerId,  String? customerName,  String? id,  String? method,  String? number,  String? paidOn,  String? reference)?  $default,) {final _that = this;
switch (_that) {
case _UnmatchedClaimRow() when $default != null:
return $default(_that.amount,_that.customerId,_that.customerName,_that.id,_that.method,_that.number,_that.paidOn,_that.reference);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnmatchedClaimRow implements UnmatchedClaimRow {
  const _UnmatchedClaimRow({this.amount, this.customerId, this.customerName, this.id, this.method, this.number, this.paidOn, this.reference});
  factory _UnmatchedClaimRow.fromJson(Map<String, dynamic> json) => _$UnmatchedClaimRowFromJson(json);

@override final  int? amount;
@override final  String? customerId;
@override final  String? customerName;
@override final  String? id;
@override final  String? method;
@override final  String? number;
@override final  String? paidOn;
@override final  String? reference;

/// Create a copy of UnmatchedClaimRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnmatchedClaimRowCopyWith<_UnmatchedClaimRow> get copyWith => __$UnmatchedClaimRowCopyWithImpl<_UnmatchedClaimRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnmatchedClaimRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnmatchedClaimRow&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.id, id) || other.id == id)&&(identical(other.method, method) || other.method == method)&&(identical(other.number, number) || other.number == number)&&(identical(other.paidOn, paidOn) || other.paidOn == paidOn)&&(identical(other.reference, reference) || other.reference == reference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,customerId,customerName,id,method,number,paidOn,reference);

@override
String toString() {
  return 'UnmatchedClaimRow(amount: $amount, customerId: $customerId, customerName: $customerName, id: $id, method: $method, number: $number, paidOn: $paidOn, reference: $reference)';
}


}

/// @nodoc
abstract mixin class _$UnmatchedClaimRowCopyWith<$Res> implements $UnmatchedClaimRowCopyWith<$Res> {
  factory _$UnmatchedClaimRowCopyWith(_UnmatchedClaimRow value, $Res Function(_UnmatchedClaimRow) _then) = __$UnmatchedClaimRowCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? customerId, String? customerName, String? id, String? method, String? number, String? paidOn, String? reference
});




}
/// @nodoc
class __$UnmatchedClaimRowCopyWithImpl<$Res>
    implements _$UnmatchedClaimRowCopyWith<$Res> {
  __$UnmatchedClaimRowCopyWithImpl(this._self, this._then);

  final _UnmatchedClaimRow _self;
  final $Res Function(_UnmatchedClaimRow) _then;

/// Create a copy of UnmatchedClaimRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? id = freezed,Object? method = freezed,Object? number = freezed,Object? paidOn = freezed,Object? reference = freezed,}) {
  return _then(_UnmatchedClaimRow(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paidOn: freezed == paidOn ? _self.paidOn : paidOn // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
