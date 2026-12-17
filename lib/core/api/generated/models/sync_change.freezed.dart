// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_change.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncChange {

/// the record as its own GET endpoint returns it
 dynamic get data; String? get id; SyncChangeOp? get op; SyncChangeType? get type;
/// Create a copy of SyncChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncChangeCopyWith<SyncChange> get copyWith => _$SyncChangeCopyWithImpl<SyncChange>(this as SyncChange, _$identity);

  /// Serializes this SyncChange to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncChange&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.id, id) || other.id == id)&&(identical(other.op, op) || other.op == op)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),id,op,type);

@override
String toString() {
  return 'SyncChange(data: $data, id: $id, op: $op, type: $type)';
}


}

/// @nodoc
abstract mixin class $SyncChangeCopyWith<$Res>  {
  factory $SyncChangeCopyWith(SyncChange value, $Res Function(SyncChange) _then) = _$SyncChangeCopyWithImpl;
@useResult
$Res call({
 dynamic data, String? id, SyncChangeOp? op, SyncChangeType? type
});




}
/// @nodoc
class _$SyncChangeCopyWithImpl<$Res>
    implements $SyncChangeCopyWith<$Res> {
  _$SyncChangeCopyWithImpl(this._self, this._then);

  final SyncChange _self;
  final $Res Function(SyncChange) _then;

/// Create a copy of SyncChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? id = freezed,Object? op = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as dynamic,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,op: freezed == op ? _self.op : op // ignore: cast_nullable_to_non_nullable
as SyncChangeOp?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SyncChangeType?,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncChange].
extension SyncChangePatterns on SyncChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncChange value)  $default,){
final _that = this;
switch (_that) {
case _SyncChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncChange value)?  $default,){
final _that = this;
switch (_that) {
case _SyncChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( dynamic data,  String? id,  SyncChangeOp? op,  SyncChangeType? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncChange() when $default != null:
return $default(_that.data,_that.id,_that.op,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( dynamic data,  String? id,  SyncChangeOp? op,  SyncChangeType? type)  $default,) {final _that = this;
switch (_that) {
case _SyncChange():
return $default(_that.data,_that.id,_that.op,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( dynamic data,  String? id,  SyncChangeOp? op,  SyncChangeType? type)?  $default,) {final _that = this;
switch (_that) {
case _SyncChange() when $default != null:
return $default(_that.data,_that.id,_that.op,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncChange implements SyncChange {
  const _SyncChange({this.data, this.id, this.op, this.type});
  factory _SyncChange.fromJson(Map<String, dynamic> json) => _$SyncChangeFromJson(json);

/// the record as its own GET endpoint returns it
@override final  dynamic data;
@override final  String? id;
@override final  SyncChangeOp? op;
@override final  SyncChangeType? type;

/// Create a copy of SyncChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncChangeCopyWith<_SyncChange> get copyWith => __$SyncChangeCopyWithImpl<_SyncChange>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncChangeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncChange&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.id, id) || other.id == id)&&(identical(other.op, op) || other.op == op)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),id,op,type);

@override
String toString() {
  return 'SyncChange(data: $data, id: $id, op: $op, type: $type)';
}


}

/// @nodoc
abstract mixin class _$SyncChangeCopyWith<$Res> implements $SyncChangeCopyWith<$Res> {
  factory _$SyncChangeCopyWith(_SyncChange value, $Res Function(_SyncChange) _then) = __$SyncChangeCopyWithImpl;
@override @useResult
$Res call({
 dynamic data, String? id, SyncChangeOp? op, SyncChangeType? type
});




}
/// @nodoc
class __$SyncChangeCopyWithImpl<$Res>
    implements _$SyncChangeCopyWith<$Res> {
  __$SyncChangeCopyWithImpl(this._self, this._then);

  final _SyncChange _self;
  final $Res Function(_SyncChange) _then;

/// Create a copy of SyncChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? id = freezed,Object? op = freezed,Object? type = freezed,}) {
  return _then(_SyncChange(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as dynamic,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,op: freezed == op ? _self.op : op // ignore: cast_nullable_to_non_nullable
as SyncChangeOp?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SyncChangeType?,
  ));
}


}

// dart format on
