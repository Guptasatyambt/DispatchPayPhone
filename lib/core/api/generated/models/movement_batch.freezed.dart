// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movement_batch.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MovementBatch {

 String? get batchNumber; String? get id;
/// Create a copy of MovementBatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovementBatchCopyWith<MovementBatch> get copyWith => _$MovementBatchCopyWithImpl<MovementBatch>(this as MovementBatch, _$identity);

  /// Serializes this MovementBatch to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MovementBatch&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,batchNumber,id);

@override
String toString() {
  return 'MovementBatch(batchNumber: $batchNumber, id: $id)';
}


}

/// @nodoc
abstract mixin class $MovementBatchCopyWith<$Res>  {
  factory $MovementBatchCopyWith(MovementBatch value, $Res Function(MovementBatch) _then) = _$MovementBatchCopyWithImpl;
@useResult
$Res call({
 String? batchNumber, String? id
});




}
/// @nodoc
class _$MovementBatchCopyWithImpl<$Res>
    implements $MovementBatchCopyWith<$Res> {
  _$MovementBatchCopyWithImpl(this._self, this._then);

  final MovementBatch _self;
  final $Res Function(MovementBatch) _then;

/// Create a copy of MovementBatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? batchNumber = freezed,Object? id = freezed,}) {
  return _then(_self.copyWith(
batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MovementBatch].
extension MovementBatchPatterns on MovementBatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MovementBatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MovementBatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MovementBatch value)  $default,){
final _that = this;
switch (_that) {
case _MovementBatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MovementBatch value)?  $default,){
final _that = this;
switch (_that) {
case _MovementBatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? batchNumber,  String? id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MovementBatch() when $default != null:
return $default(_that.batchNumber,_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? batchNumber,  String? id)  $default,) {final _that = this;
switch (_that) {
case _MovementBatch():
return $default(_that.batchNumber,_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? batchNumber,  String? id)?  $default,) {final _that = this;
switch (_that) {
case _MovementBatch() when $default != null:
return $default(_that.batchNumber,_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MovementBatch implements MovementBatch {
  const _MovementBatch({this.batchNumber, this.id});
  factory _MovementBatch.fromJson(Map<String, dynamic> json) => _$MovementBatchFromJson(json);

@override final  String? batchNumber;
@override final  String? id;

/// Create a copy of MovementBatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MovementBatchCopyWith<_MovementBatch> get copyWith => __$MovementBatchCopyWithImpl<_MovementBatch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MovementBatchToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MovementBatch&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,batchNumber,id);

@override
String toString() {
  return 'MovementBatch(batchNumber: $batchNumber, id: $id)';
}


}

/// @nodoc
abstract mixin class _$MovementBatchCopyWith<$Res> implements $MovementBatchCopyWith<$Res> {
  factory _$MovementBatchCopyWith(_MovementBatch value, $Res Function(_MovementBatch) _then) = __$MovementBatchCopyWithImpl;
@override @useResult
$Res call({
 String? batchNumber, String? id
});




}
/// @nodoc
class __$MovementBatchCopyWithImpl<$Res>
    implements _$MovementBatchCopyWith<$Res> {
  __$MovementBatchCopyWithImpl(this._self, this._then);

  final _MovementBatch _self;
  final $Res Function(_MovementBatch) _then;

/// Create a copy of MovementBatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? batchNumber = freezed,Object? id = freezed,}) {
  return _then(_MovementBatch(
batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
