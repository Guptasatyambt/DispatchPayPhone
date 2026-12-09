// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'godown_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GodownView {

 DateTime? get createdAt; String? get id; String? get name; DateTime? get updatedAt; int? get version;
/// Create a copy of GodownView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GodownViewCopyWith<GodownView> get copyWith => _$GodownViewCopyWithImpl<GodownView>(this as GodownView, _$identity);

  /// Serializes this GodownView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GodownView&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,id,name,updatedAt,version);

@override
String toString() {
  return 'GodownView(createdAt: $createdAt, id: $id, name: $name, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class $GodownViewCopyWith<$Res>  {
  factory $GodownViewCopyWith(GodownView value, $Res Function(GodownView) _then) = _$GodownViewCopyWithImpl;
@useResult
$Res call({
 DateTime? createdAt, String? id, String? name, DateTime? updatedAt, int? version
});




}
/// @nodoc
class _$GodownViewCopyWithImpl<$Res>
    implements $GodownViewCopyWith<$Res> {
  _$GodownViewCopyWithImpl(this._self, this._then);

  final GodownView _self;
  final $Res Function(GodownView) _then;

/// Create a copy of GodownView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createdAt = freezed,Object? id = freezed,Object? name = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [GodownView].
extension GodownViewPatterns on GodownView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GodownView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GodownView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GodownView value)  $default,){
final _that = this;
switch (_that) {
case _GodownView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GodownView value)?  $default,){
final _that = this;
switch (_that) {
case _GodownView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? createdAt,  String? id,  String? name,  DateTime? updatedAt,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GodownView() when $default != null:
return $default(_that.createdAt,_that.id,_that.name,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? createdAt,  String? id,  String? name,  DateTime? updatedAt,  int? version)  $default,) {final _that = this;
switch (_that) {
case _GodownView():
return $default(_that.createdAt,_that.id,_that.name,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? createdAt,  String? id,  String? name,  DateTime? updatedAt,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _GodownView() when $default != null:
return $default(_that.createdAt,_that.id,_that.name,_that.updatedAt,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GodownView implements GodownView {
  const _GodownView({this.createdAt, this.id, this.name, this.updatedAt, this.version});
  factory _GodownView.fromJson(Map<String, dynamic> json) => _$GodownViewFromJson(json);

@override final  DateTime? createdAt;
@override final  String? id;
@override final  String? name;
@override final  DateTime? updatedAt;
@override final  int? version;

/// Create a copy of GodownView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GodownViewCopyWith<_GodownView> get copyWith => __$GodownViewCopyWithImpl<_GodownView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GodownViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GodownView&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,id,name,updatedAt,version);

@override
String toString() {
  return 'GodownView(createdAt: $createdAt, id: $id, name: $name, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class _$GodownViewCopyWith<$Res> implements $GodownViewCopyWith<$Res> {
  factory _$GodownViewCopyWith(_GodownView value, $Res Function(_GodownView) _then) = __$GodownViewCopyWithImpl;
@override @useResult
$Res call({
 DateTime? createdAt, String? id, String? name, DateTime? updatedAt, int? version
});




}
/// @nodoc
class __$GodownViewCopyWithImpl<$Res>
    implements _$GodownViewCopyWith<$Res> {
  __$GodownViewCopyWithImpl(this._self, this._then);

  final _GodownView _self;
  final $Res Function(_GodownView) _then;

/// Create a copy of GodownView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createdAt = freezed,Object? id = freezed,Object? name = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_GodownView(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
