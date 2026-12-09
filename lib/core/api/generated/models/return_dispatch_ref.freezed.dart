// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_dispatch_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnDispatchRef {

 String? get id; String? get number;
/// Create a copy of ReturnDispatchRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnDispatchRefCopyWith<ReturnDispatchRef> get copyWith => _$ReturnDispatchRefCopyWithImpl<ReturnDispatchRef>(this as ReturnDispatchRef, _$identity);

  /// Serializes this ReturnDispatchRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnDispatchRef&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,number);

@override
String toString() {
  return 'ReturnDispatchRef(id: $id, number: $number)';
}


}

/// @nodoc
abstract mixin class $ReturnDispatchRefCopyWith<$Res>  {
  factory $ReturnDispatchRefCopyWith(ReturnDispatchRef value, $Res Function(ReturnDispatchRef) _then) = _$ReturnDispatchRefCopyWithImpl;
@useResult
$Res call({
 String? id, String? number
});




}
/// @nodoc
class _$ReturnDispatchRefCopyWithImpl<$Res>
    implements $ReturnDispatchRefCopyWith<$Res> {
  _$ReturnDispatchRefCopyWithImpl(this._self, this._then);

  final ReturnDispatchRef _self;
  final $Res Function(ReturnDispatchRef) _then;

/// Create a copy of ReturnDispatchRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? number = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnDispatchRef].
extension ReturnDispatchRefPatterns on ReturnDispatchRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnDispatchRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnDispatchRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnDispatchRef value)  $default,){
final _that = this;
switch (_that) {
case _ReturnDispatchRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnDispatchRef value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnDispatchRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? number)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnDispatchRef() when $default != null:
return $default(_that.id,_that.number);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? number)  $default,) {final _that = this;
switch (_that) {
case _ReturnDispatchRef():
return $default(_that.id,_that.number);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? number)?  $default,) {final _that = this;
switch (_that) {
case _ReturnDispatchRef() when $default != null:
return $default(_that.id,_that.number);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnDispatchRef implements ReturnDispatchRef {
  const _ReturnDispatchRef({this.id, this.number});
  factory _ReturnDispatchRef.fromJson(Map<String, dynamic> json) => _$ReturnDispatchRefFromJson(json);

@override final  String? id;
@override final  String? number;

/// Create a copy of ReturnDispatchRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnDispatchRefCopyWith<_ReturnDispatchRef> get copyWith => __$ReturnDispatchRefCopyWithImpl<_ReturnDispatchRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnDispatchRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnDispatchRef&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,number);

@override
String toString() {
  return 'ReturnDispatchRef(id: $id, number: $number)';
}


}

/// @nodoc
abstract mixin class _$ReturnDispatchRefCopyWith<$Res> implements $ReturnDispatchRefCopyWith<$Res> {
  factory _$ReturnDispatchRefCopyWith(_ReturnDispatchRef value, $Res Function(_ReturnDispatchRef) _then) = __$ReturnDispatchRefCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? number
});




}
/// @nodoc
class __$ReturnDispatchRefCopyWithImpl<$Res>
    implements _$ReturnDispatchRefCopyWith<$Res> {
  __$ReturnDispatchRefCopyWithImpl(this._self, this._then);

  final _ReturnDispatchRef _self;
  final $Res Function(_ReturnDispatchRef) _then;

/// Create a copy of ReturnDispatchRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? number = freezed,}) {
  return _then(_ReturnDispatchRef(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
