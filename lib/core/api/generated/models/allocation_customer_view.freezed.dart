// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'allocation_customer_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AllocationCustomerView {

 String? get id; String? get name;
/// Create a copy of AllocationCustomerView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllocationCustomerViewCopyWith<AllocationCustomerView> get copyWith => _$AllocationCustomerViewCopyWithImpl<AllocationCustomerView>(this as AllocationCustomerView, _$identity);

  /// Serializes this AllocationCustomerView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllocationCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'AllocationCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $AllocationCustomerViewCopyWith<$Res>  {
  factory $AllocationCustomerViewCopyWith(AllocationCustomerView value, $Res Function(AllocationCustomerView) _then) = _$AllocationCustomerViewCopyWithImpl;
@useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class _$AllocationCustomerViewCopyWithImpl<$Res>
    implements $AllocationCustomerViewCopyWith<$Res> {
  _$AllocationCustomerViewCopyWithImpl(this._self, this._then);

  final AllocationCustomerView _self;
  final $Res Function(AllocationCustomerView) _then;

/// Create a copy of AllocationCustomerView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AllocationCustomerView].
extension AllocationCustomerViewPatterns on AllocationCustomerView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllocationCustomerView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllocationCustomerView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllocationCustomerView value)  $default,){
final _that = this;
switch (_that) {
case _AllocationCustomerView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllocationCustomerView value)?  $default,){
final _that = this;
switch (_that) {
case _AllocationCustomerView() when $default != null:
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
case _AllocationCustomerView() when $default != null:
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
case _AllocationCustomerView():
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
case _AllocationCustomerView() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllocationCustomerView implements AllocationCustomerView {
  const _AllocationCustomerView({this.id, this.name});
  factory _AllocationCustomerView.fromJson(Map<String, dynamic> json) => _$AllocationCustomerViewFromJson(json);

@override final  String? id;
@override final  String? name;

/// Create a copy of AllocationCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllocationCustomerViewCopyWith<_AllocationCustomerView> get copyWith => __$AllocationCustomerViewCopyWithImpl<_AllocationCustomerView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllocationCustomerViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllocationCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'AllocationCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$AllocationCustomerViewCopyWith<$Res> implements $AllocationCustomerViewCopyWith<$Res> {
  factory _$AllocationCustomerViewCopyWith(_AllocationCustomerView value, $Res Function(_AllocationCustomerView) _then) = __$AllocationCustomerViewCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class __$AllocationCustomerViewCopyWithImpl<$Res>
    implements _$AllocationCustomerViewCopyWith<$Res> {
  __$AllocationCustomerViewCopyWithImpl(this._self, this._then);

  final _AllocationCustomerView _self;
  final $Res Function(_AllocationCustomerView) _then;

/// Create a copy of AllocationCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_AllocationCustomerView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
