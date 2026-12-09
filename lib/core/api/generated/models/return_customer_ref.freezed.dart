// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_customer_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnCustomerRef {

 String? get id; String? get name;
/// Create a copy of ReturnCustomerRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnCustomerRefCopyWith<ReturnCustomerRef> get copyWith => _$ReturnCustomerRefCopyWithImpl<ReturnCustomerRef>(this as ReturnCustomerRef, _$identity);

  /// Serializes this ReturnCustomerRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnCustomerRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'ReturnCustomerRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $ReturnCustomerRefCopyWith<$Res>  {
  factory $ReturnCustomerRefCopyWith(ReturnCustomerRef value, $Res Function(ReturnCustomerRef) _then) = _$ReturnCustomerRefCopyWithImpl;
@useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class _$ReturnCustomerRefCopyWithImpl<$Res>
    implements $ReturnCustomerRefCopyWith<$Res> {
  _$ReturnCustomerRefCopyWithImpl(this._self, this._then);

  final ReturnCustomerRef _self;
  final $Res Function(ReturnCustomerRef) _then;

/// Create a copy of ReturnCustomerRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnCustomerRef].
extension ReturnCustomerRefPatterns on ReturnCustomerRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnCustomerRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnCustomerRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnCustomerRef value)  $default,){
final _that = this;
switch (_that) {
case _ReturnCustomerRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnCustomerRef value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnCustomerRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnCustomerRef() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name)  $default,) {final _that = this;
switch (_that) {
case _ReturnCustomerRef():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _ReturnCustomerRef() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnCustomerRef implements ReturnCustomerRef {
  const _ReturnCustomerRef({this.id, this.name});
  factory _ReturnCustomerRef.fromJson(Map<String, dynamic> json) => _$ReturnCustomerRefFromJson(json);

@override final  String? id;
@override final  String? name;

/// Create a copy of ReturnCustomerRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnCustomerRefCopyWith<_ReturnCustomerRef> get copyWith => __$ReturnCustomerRefCopyWithImpl<_ReturnCustomerRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnCustomerRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnCustomerRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'ReturnCustomerRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ReturnCustomerRefCopyWith<$Res> implements $ReturnCustomerRefCopyWith<$Res> {
  factory _$ReturnCustomerRefCopyWith(_ReturnCustomerRef value, $Res Function(_ReturnCustomerRef) _then) = __$ReturnCustomerRefCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class __$ReturnCustomerRefCopyWithImpl<$Res>
    implements _$ReturnCustomerRefCopyWith<$Res> {
  __$ReturnCustomerRefCopyWithImpl(this._self, this._then);

  final _ReturnCustomerRef _self;
  final $Res Function(_ReturnCustomerRef) _then;

/// Create a copy of ReturnCustomerRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_ReturnCustomerRef(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
