// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnRef {

 String? get id; String? get number; DateTime? get receivedAt; ReturnRefStatus? get status;
/// Create a copy of ReturnRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnRefCopyWith<ReturnRef> get copyWith => _$ReturnRefCopyWithImpl<ReturnRef>(this as ReturnRef, _$identity);

  /// Serializes this ReturnRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnRef&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,number,receivedAt,status);

@override
String toString() {
  return 'ReturnRef(id: $id, number: $number, receivedAt: $receivedAt, status: $status)';
}


}

/// @nodoc
abstract mixin class $ReturnRefCopyWith<$Res>  {
  factory $ReturnRefCopyWith(ReturnRef value, $Res Function(ReturnRef) _then) = _$ReturnRefCopyWithImpl;
@useResult
$Res call({
 String? id, String? number, DateTime? receivedAt, ReturnRefStatus? status
});




}
/// @nodoc
class _$ReturnRefCopyWithImpl<$Res>
    implements $ReturnRefCopyWith<$Res> {
  _$ReturnRefCopyWithImpl(this._self, this._then);

  final ReturnRef _self;
  final $Res Function(ReturnRef) _then;

/// Create a copy of ReturnRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? number = freezed,Object? receivedAt = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReturnRefStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnRef].
extension ReturnRefPatterns on ReturnRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnRef value)  $default,){
final _that = this;
switch (_that) {
case _ReturnRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnRef value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? number,  DateTime? receivedAt,  ReturnRefStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnRef() when $default != null:
return $default(_that.id,_that.number,_that.receivedAt,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? number,  DateTime? receivedAt,  ReturnRefStatus? status)  $default,) {final _that = this;
switch (_that) {
case _ReturnRef():
return $default(_that.id,_that.number,_that.receivedAt,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? number,  DateTime? receivedAt,  ReturnRefStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _ReturnRef() when $default != null:
return $default(_that.id,_that.number,_that.receivedAt,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnRef implements ReturnRef {
  const _ReturnRef({this.id, this.number, this.receivedAt, this.status});
  factory _ReturnRef.fromJson(Map<String, dynamic> json) => _$ReturnRefFromJson(json);

@override final  String? id;
@override final  String? number;
@override final  DateTime? receivedAt;
@override final  ReturnRefStatus? status;

/// Create a copy of ReturnRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnRefCopyWith<_ReturnRef> get copyWith => __$ReturnRefCopyWithImpl<_ReturnRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnRef&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,number,receivedAt,status);

@override
String toString() {
  return 'ReturnRef(id: $id, number: $number, receivedAt: $receivedAt, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ReturnRefCopyWith<$Res> implements $ReturnRefCopyWith<$Res> {
  factory _$ReturnRefCopyWith(_ReturnRef value, $Res Function(_ReturnRef) _then) = __$ReturnRefCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? number, DateTime? receivedAt, ReturnRefStatus? status
});




}
/// @nodoc
class __$ReturnRefCopyWithImpl<$Res>
    implements _$ReturnRefCopyWith<$Res> {
  __$ReturnRefCopyWithImpl(this._self, this._then);

  final _ReturnRef _self;
  final $Res Function(_ReturnRef) _then;

/// Create a copy of ReturnRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? number = freezed,Object? receivedAt = freezed,Object? status = freezed,}) {
  return _then(_ReturnRef(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReturnRefStatus?,
  ));
}


}

// dart format on
