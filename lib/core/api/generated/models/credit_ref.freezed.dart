// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditRef {

 int? get amount; String? get date; String? get id; String? get kind; String? get number; CreditRefStatus? get status; String? get type;
/// Create a copy of CreditRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditRefCopyWith<CreditRef> get copyWith => _$CreditRefCopyWithImpl<CreditRef>(this as CreditRef, _$identity);

  /// Serializes this CreditRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditRef&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date)&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,date,id,kind,number,status,type);

@override
String toString() {
  return 'CreditRef(amount: $amount, date: $date, id: $id, kind: $kind, number: $number, status: $status, type: $type)';
}


}

/// @nodoc
abstract mixin class $CreditRefCopyWith<$Res>  {
  factory $CreditRefCopyWith(CreditRef value, $Res Function(CreditRef) _then) = _$CreditRefCopyWithImpl;
@useResult
$Res call({
 int? amount, String? date, String? id, String? kind, String? number, CreditRefStatus? status, String? type
});




}
/// @nodoc
class _$CreditRefCopyWithImpl<$Res>
    implements $CreditRefCopyWith<$Res> {
  _$CreditRefCopyWithImpl(this._self, this._then);

  final CreditRef _self;
  final $Res Function(CreditRef) _then;

/// Create a copy of CreditRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? date = freezed,Object? id = freezed,Object? kind = freezed,Object? number = freezed,Object? status = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CreditRefStatus?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditRef].
extension CreditRefPatterns on CreditRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditRef value)  $default,){
final _that = this;
switch (_that) {
case _CreditRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditRef value)?  $default,){
final _that = this;
switch (_that) {
case _CreditRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? date,  String? id,  String? kind,  String? number,  CreditRefStatus? status,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditRef() when $default != null:
return $default(_that.amount,_that.date,_that.id,_that.kind,_that.number,_that.status,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? date,  String? id,  String? kind,  String? number,  CreditRefStatus? status,  String? type)  $default,) {final _that = this;
switch (_that) {
case _CreditRef():
return $default(_that.amount,_that.date,_that.id,_that.kind,_that.number,_that.status,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? date,  String? id,  String? kind,  String? number,  CreditRefStatus? status,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _CreditRef() when $default != null:
return $default(_that.amount,_that.date,_that.id,_that.kind,_that.number,_that.status,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditRef implements CreditRef {
  const _CreditRef({this.amount, this.date, this.id, this.kind, this.number, this.status, this.type});
  factory _CreditRef.fromJson(Map<String, dynamic> json) => _$CreditRefFromJson(json);

@override final  int? amount;
@override final  String? date;
@override final  String? id;
@override final  String? kind;
@override final  String? number;
@override final  CreditRefStatus? status;
@override final  String? type;

/// Create a copy of CreditRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditRefCopyWith<_CreditRef> get copyWith => __$CreditRefCopyWithImpl<_CreditRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditRef&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date)&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,date,id,kind,number,status,type);

@override
String toString() {
  return 'CreditRef(amount: $amount, date: $date, id: $id, kind: $kind, number: $number, status: $status, type: $type)';
}


}

/// @nodoc
abstract mixin class _$CreditRefCopyWith<$Res> implements $CreditRefCopyWith<$Res> {
  factory _$CreditRefCopyWith(_CreditRef value, $Res Function(_CreditRef) _then) = __$CreditRefCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? date, String? id, String? kind, String? number, CreditRefStatus? status, String? type
});




}
/// @nodoc
class __$CreditRefCopyWithImpl<$Res>
    implements _$CreditRefCopyWith<$Res> {
  __$CreditRefCopyWithImpl(this._self, this._then);

  final _CreditRef _self;
  final $Res Function(_CreditRef) _then;

/// Create a copy of CreditRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? date = freezed,Object? id = freezed,Object? kind = freezed,Object? number = freezed,Object? status = freezed,Object? type = freezed,}) {
  return _then(_CreditRef(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CreditRefStatus?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
