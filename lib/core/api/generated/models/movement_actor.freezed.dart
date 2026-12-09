// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movement_actor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MovementActor {

 String? get membershipId; String? get type;
/// Create a copy of MovementActor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovementActorCopyWith<MovementActor> get copyWith => _$MovementActorCopyWithImpl<MovementActor>(this as MovementActor, _$identity);

  /// Serializes this MovementActor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MovementActor&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,membershipId,type);

@override
String toString() {
  return 'MovementActor(membershipId: $membershipId, type: $type)';
}


}

/// @nodoc
abstract mixin class $MovementActorCopyWith<$Res>  {
  factory $MovementActorCopyWith(MovementActor value, $Res Function(MovementActor) _then) = _$MovementActorCopyWithImpl;
@useResult
$Res call({
 String? membershipId, String? type
});




}
/// @nodoc
class _$MovementActorCopyWithImpl<$Res>
    implements $MovementActorCopyWith<$Res> {
  _$MovementActorCopyWithImpl(this._self, this._then);

  final MovementActor _self;
  final $Res Function(MovementActor) _then;

/// Create a copy of MovementActor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? membershipId = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MovementActor].
extension MovementActorPatterns on MovementActor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MovementActor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MovementActor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MovementActor value)  $default,){
final _that = this;
switch (_that) {
case _MovementActor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MovementActor value)?  $default,){
final _that = this;
switch (_that) {
case _MovementActor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? membershipId,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MovementActor() when $default != null:
return $default(_that.membershipId,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? membershipId,  String? type)  $default,) {final _that = this;
switch (_that) {
case _MovementActor():
return $default(_that.membershipId,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? membershipId,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _MovementActor() when $default != null:
return $default(_that.membershipId,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MovementActor implements MovementActor {
  const _MovementActor({this.membershipId, this.type});
  factory _MovementActor.fromJson(Map<String, dynamic> json) => _$MovementActorFromJson(json);

@override final  String? membershipId;
@override final  String? type;

/// Create a copy of MovementActor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MovementActorCopyWith<_MovementActor> get copyWith => __$MovementActorCopyWithImpl<_MovementActor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MovementActorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MovementActor&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,membershipId,type);

@override
String toString() {
  return 'MovementActor(membershipId: $membershipId, type: $type)';
}


}

/// @nodoc
abstract mixin class _$MovementActorCopyWith<$Res> implements $MovementActorCopyWith<$Res> {
  factory _$MovementActorCopyWith(_MovementActor value, $Res Function(_MovementActor) _then) = __$MovementActorCopyWithImpl;
@override @useResult
$Res call({
 String? membershipId, String? type
});




}
/// @nodoc
class __$MovementActorCopyWithImpl<$Res>
    implements _$MovementActorCopyWith<$Res> {
  __$MovementActorCopyWithImpl(this._self, this._then);

  final _MovementActor _self;
  final $Res Function(_MovementActor) _then;

/// Create a copy of MovementActor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? membershipId = freezed,Object? type = freezed,}) {
  return _then(_MovementActor(
membershipId: freezed == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
