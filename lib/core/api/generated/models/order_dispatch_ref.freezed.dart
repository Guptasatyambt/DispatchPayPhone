// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_dispatch_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderDispatchRef {

 DateTime? get createdAt; String? get id;/// assigned when the dispatch is confirmed
 String? get number; String? get status;
/// Create a copy of OrderDispatchRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDispatchRefCopyWith<OrderDispatchRef> get copyWith => _$OrderDispatchRefCopyWithImpl<OrderDispatchRef>(this as OrderDispatchRef, _$identity);

  /// Serializes this OrderDispatchRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDispatchRef&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,id,number,status);

@override
String toString() {
  return 'OrderDispatchRef(createdAt: $createdAt, id: $id, number: $number, status: $status)';
}


}

/// @nodoc
abstract mixin class $OrderDispatchRefCopyWith<$Res>  {
  factory $OrderDispatchRefCopyWith(OrderDispatchRef value, $Res Function(OrderDispatchRef) _then) = _$OrderDispatchRefCopyWithImpl;
@useResult
$Res call({
 DateTime? createdAt, String? id, String? number, String? status
});




}
/// @nodoc
class _$OrderDispatchRefCopyWithImpl<$Res>
    implements $OrderDispatchRefCopyWith<$Res> {
  _$OrderDispatchRefCopyWithImpl(this._self, this._then);

  final OrderDispatchRef _self;
  final $Res Function(OrderDispatchRef) _then;

/// Create a copy of OrderDispatchRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createdAt = freezed,Object? id = freezed,Object? number = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderDispatchRef].
extension OrderDispatchRefPatterns on OrderDispatchRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDispatchRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDispatchRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDispatchRef value)  $default,){
final _that = this;
switch (_that) {
case _OrderDispatchRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDispatchRef value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDispatchRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? createdAt,  String? id,  String? number,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDispatchRef() when $default != null:
return $default(_that.createdAt,_that.id,_that.number,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? createdAt,  String? id,  String? number,  String? status)  $default,) {final _that = this;
switch (_that) {
case _OrderDispatchRef():
return $default(_that.createdAt,_that.id,_that.number,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? createdAt,  String? id,  String? number,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _OrderDispatchRef() when $default != null:
return $default(_that.createdAt,_that.id,_that.number,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderDispatchRef implements OrderDispatchRef {
  const _OrderDispatchRef({this.createdAt, this.id, this.number, this.status});
  factory _OrderDispatchRef.fromJson(Map<String, dynamic> json) => _$OrderDispatchRefFromJson(json);

@override final  DateTime? createdAt;
@override final  String? id;
/// assigned when the dispatch is confirmed
@override final  String? number;
@override final  String? status;

/// Create a copy of OrderDispatchRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDispatchRefCopyWith<_OrderDispatchRef> get copyWith => __$OrderDispatchRefCopyWithImpl<_OrderDispatchRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderDispatchRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDispatchRef&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,id,number,status);

@override
String toString() {
  return 'OrderDispatchRef(createdAt: $createdAt, id: $id, number: $number, status: $status)';
}


}

/// @nodoc
abstract mixin class _$OrderDispatchRefCopyWith<$Res> implements $OrderDispatchRefCopyWith<$Res> {
  factory _$OrderDispatchRefCopyWith(_OrderDispatchRef value, $Res Function(_OrderDispatchRef) _then) = __$OrderDispatchRefCopyWithImpl;
@override @useResult
$Res call({
 DateTime? createdAt, String? id, String? number, String? status
});




}
/// @nodoc
class __$OrderDispatchRefCopyWithImpl<$Res>
    implements _$OrderDispatchRefCopyWith<$Res> {
  __$OrderDispatchRefCopyWithImpl(this._self, this._then);

  final _OrderDispatchRef _self;
  final $Res Function(_OrderDispatchRef) _then;

/// Create a copy of OrderDispatchRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createdAt = freezed,Object? id = freezed,Object? number = freezed,Object? status = freezed,}) {
  return _then(_OrderDispatchRef(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
