// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'matching_customer_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MatchingCustomerView {

 String? get id; String? get name;
/// Create a copy of MatchingCustomerView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MatchingCustomerViewCopyWith<MatchingCustomerView> get copyWith => _$MatchingCustomerViewCopyWithImpl<MatchingCustomerView>(this as MatchingCustomerView, _$identity);

  /// Serializes this MatchingCustomerView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MatchingCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'MatchingCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $MatchingCustomerViewCopyWith<$Res>  {
  factory $MatchingCustomerViewCopyWith(MatchingCustomerView value, $Res Function(MatchingCustomerView) _then) = _$MatchingCustomerViewCopyWithImpl;
@useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class _$MatchingCustomerViewCopyWithImpl<$Res>
    implements $MatchingCustomerViewCopyWith<$Res> {
  _$MatchingCustomerViewCopyWithImpl(this._self, this._then);

  final MatchingCustomerView _self;
  final $Res Function(MatchingCustomerView) _then;

/// Create a copy of MatchingCustomerView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MatchingCustomerView].
extension MatchingCustomerViewPatterns on MatchingCustomerView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MatchingCustomerView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MatchingCustomerView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MatchingCustomerView value)  $default,){
final _that = this;
switch (_that) {
case _MatchingCustomerView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MatchingCustomerView value)?  $default,){
final _that = this;
switch (_that) {
case _MatchingCustomerView() when $default != null:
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
case _MatchingCustomerView() when $default != null:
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
case _MatchingCustomerView():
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
case _MatchingCustomerView() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MatchingCustomerView implements MatchingCustomerView {
  const _MatchingCustomerView({this.id, this.name});
  factory _MatchingCustomerView.fromJson(Map<String, dynamic> json) => _$MatchingCustomerViewFromJson(json);

@override final  String? id;
@override final  String? name;

/// Create a copy of MatchingCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MatchingCustomerViewCopyWith<_MatchingCustomerView> get copyWith => __$MatchingCustomerViewCopyWithImpl<_MatchingCustomerView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MatchingCustomerViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MatchingCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'MatchingCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$MatchingCustomerViewCopyWith<$Res> implements $MatchingCustomerViewCopyWith<$Res> {
  factory _$MatchingCustomerViewCopyWith(_MatchingCustomerView value, $Res Function(_MatchingCustomerView) _then) = __$MatchingCustomerViewCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class __$MatchingCustomerViewCopyWithImpl<$Res>
    implements _$MatchingCustomerViewCopyWith<$Res> {
  __$MatchingCustomerViewCopyWithImpl(this._self, this._then);

  final _MatchingCustomerView _self;
  final $Res Function(_MatchingCustomerView) _then;

/// Create a copy of MatchingCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_MatchingCustomerView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
