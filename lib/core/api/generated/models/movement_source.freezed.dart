// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movement_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MovementSource {

 String? get id; int? get line; String? get type;
/// Create a copy of MovementSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovementSourceCopyWith<MovementSource> get copyWith => _$MovementSourceCopyWithImpl<MovementSource>(this as MovementSource, _$identity);

  /// Serializes this MovementSource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MovementSource&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,line,type);

@override
String toString() {
  return 'MovementSource(id: $id, line: $line, type: $type)';
}


}

/// @nodoc
abstract mixin class $MovementSourceCopyWith<$Res>  {
  factory $MovementSourceCopyWith(MovementSource value, $Res Function(MovementSource) _then) = _$MovementSourceCopyWithImpl;
@useResult
$Res call({
 String? id, int? line, String? type
});




}
/// @nodoc
class _$MovementSourceCopyWithImpl<$Res>
    implements $MovementSourceCopyWith<$Res> {
  _$MovementSourceCopyWithImpl(this._self, this._then);

  final MovementSource _self;
  final $Res Function(MovementSource) _then;

/// Create a copy of MovementSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? line = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MovementSource].
extension MovementSourcePatterns on MovementSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MovementSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MovementSource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MovementSource value)  $default,){
final _that = this;
switch (_that) {
case _MovementSource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MovementSource value)?  $default,){
final _that = this;
switch (_that) {
case _MovementSource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  int? line,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MovementSource() when $default != null:
return $default(_that.id,_that.line,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  int? line,  String? type)  $default,) {final _that = this;
switch (_that) {
case _MovementSource():
return $default(_that.id,_that.line,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  int? line,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _MovementSource() when $default != null:
return $default(_that.id,_that.line,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MovementSource implements MovementSource {
  const _MovementSource({this.id, this.line, this.type});
  factory _MovementSource.fromJson(Map<String, dynamic> json) => _$MovementSourceFromJson(json);

@override final  String? id;
@override final  int? line;
@override final  String? type;

/// Create a copy of MovementSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MovementSourceCopyWith<_MovementSource> get copyWith => __$MovementSourceCopyWithImpl<_MovementSource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MovementSourceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MovementSource&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,line,type);

@override
String toString() {
  return 'MovementSource(id: $id, line: $line, type: $type)';
}


}

/// @nodoc
abstract mixin class _$MovementSourceCopyWith<$Res> implements $MovementSourceCopyWith<$Res> {
  factory _$MovementSourceCopyWith(_MovementSource value, $Res Function(_MovementSource) _then) = __$MovementSourceCopyWithImpl;
@override @useResult
$Res call({
 String? id, int? line, String? type
});




}
/// @nodoc
class __$MovementSourceCopyWithImpl<$Res>
    implements _$MovementSourceCopyWith<$Res> {
  __$MovementSourceCopyWithImpl(this._self, this._then);

  final _MovementSource _self;
  final $Res Function(_MovementSource) _then;

/// Create a copy of MovementSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? line = freezed,Object? type = freezed,}) {
  return _then(_MovementSource(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
