// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'command_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommandResult {

 String? get clientCommandId; CommandError? get error;/// the outcome stored when the same command was applied before
 bool? get replayed; String? get resourceId;/// <code>ORDER</code>, <code>DISPATCH</code>, <code>RETURN</code>, <code>STOCK_DOCUMENT</code> or <code>VOICE_COMMAND</code>
 String? get resourceType;/// JSON object; see the operation description for its fields
 dynamic get result; CommandResultStatus? get status; String? get type;
/// Create a copy of CommandResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommandResultCopyWith<CommandResult> get copyWith => _$CommandResultCopyWithImpl<CommandResult>(this as CommandResult, _$identity);

  /// Serializes this CommandResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommandResult&&(identical(other.clientCommandId, clientCommandId) || other.clientCommandId == clientCommandId)&&(identical(other.error, error) || other.error == error)&&(identical(other.replayed, replayed) || other.replayed == replayed)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&const DeepCollectionEquality().equals(other.result, result)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientCommandId,error,replayed,resourceId,resourceType,const DeepCollectionEquality().hash(result),status,type);

@override
String toString() {
  return 'CommandResult(clientCommandId: $clientCommandId, error: $error, replayed: $replayed, resourceId: $resourceId, resourceType: $resourceType, result: $result, status: $status, type: $type)';
}


}

/// @nodoc
abstract mixin class $CommandResultCopyWith<$Res>  {
  factory $CommandResultCopyWith(CommandResult value, $Res Function(CommandResult) _then) = _$CommandResultCopyWithImpl;
@useResult
$Res call({
 String? clientCommandId, CommandError? error, bool? replayed, String? resourceId, String? resourceType, dynamic result, CommandResultStatus? status, String? type
});


$CommandErrorCopyWith<$Res>? get error;

}
/// @nodoc
class _$CommandResultCopyWithImpl<$Res>
    implements $CommandResultCopyWith<$Res> {
  _$CommandResultCopyWithImpl(this._self, this._then);

  final CommandResult _self;
  final $Res Function(CommandResult) _then;

/// Create a copy of CommandResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientCommandId = freezed,Object? error = freezed,Object? replayed = freezed,Object? resourceId = freezed,Object? resourceType = freezed,Object? result = freezed,Object? status = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
clientCommandId: freezed == clientCommandId ? _self.clientCommandId : clientCommandId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as CommandError?,replayed: freezed == replayed ? _self.replayed : replayed // ignore: cast_nullable_to_non_nullable
as bool?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as String?,resourceType: freezed == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as dynamic,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommandResultStatus?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CommandResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommandErrorCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $CommandErrorCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommandResult].
extension CommandResultPatterns on CommandResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommandResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommandResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommandResult value)  $default,){
final _that = this;
switch (_that) {
case _CommandResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommandResult value)?  $default,){
final _that = this;
switch (_that) {
case _CommandResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? clientCommandId,  CommandError? error,  bool? replayed,  String? resourceId,  String? resourceType,  dynamic result,  CommandResultStatus? status,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommandResult() when $default != null:
return $default(_that.clientCommandId,_that.error,_that.replayed,_that.resourceId,_that.resourceType,_that.result,_that.status,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? clientCommandId,  CommandError? error,  bool? replayed,  String? resourceId,  String? resourceType,  dynamic result,  CommandResultStatus? status,  String? type)  $default,) {final _that = this;
switch (_that) {
case _CommandResult():
return $default(_that.clientCommandId,_that.error,_that.replayed,_that.resourceId,_that.resourceType,_that.result,_that.status,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? clientCommandId,  CommandError? error,  bool? replayed,  String? resourceId,  String? resourceType,  dynamic result,  CommandResultStatus? status,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _CommandResult() when $default != null:
return $default(_that.clientCommandId,_that.error,_that.replayed,_that.resourceId,_that.resourceType,_that.result,_that.status,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommandResult implements CommandResult {
  const _CommandResult({this.clientCommandId, this.error, this.replayed, this.resourceId, this.resourceType, this.result, this.status, this.type});
  factory _CommandResult.fromJson(Map<String, dynamic> json) => _$CommandResultFromJson(json);

@override final  String? clientCommandId;
@override final  CommandError? error;
/// the outcome stored when the same command was applied before
@override final  bool? replayed;
@override final  String? resourceId;
/// <code>ORDER</code>, <code>DISPATCH</code>, <code>RETURN</code>, <code>STOCK_DOCUMENT</code> or <code>VOICE_COMMAND</code>
@override final  String? resourceType;
/// JSON object; see the operation description for its fields
@override final  dynamic result;
@override final  CommandResultStatus? status;
@override final  String? type;

/// Create a copy of CommandResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommandResultCopyWith<_CommandResult> get copyWith => __$CommandResultCopyWithImpl<_CommandResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommandResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommandResult&&(identical(other.clientCommandId, clientCommandId) || other.clientCommandId == clientCommandId)&&(identical(other.error, error) || other.error == error)&&(identical(other.replayed, replayed) || other.replayed == replayed)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&const DeepCollectionEquality().equals(other.result, result)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientCommandId,error,replayed,resourceId,resourceType,const DeepCollectionEquality().hash(result),status,type);

@override
String toString() {
  return 'CommandResult(clientCommandId: $clientCommandId, error: $error, replayed: $replayed, resourceId: $resourceId, resourceType: $resourceType, result: $result, status: $status, type: $type)';
}


}

/// @nodoc
abstract mixin class _$CommandResultCopyWith<$Res> implements $CommandResultCopyWith<$Res> {
  factory _$CommandResultCopyWith(_CommandResult value, $Res Function(_CommandResult) _then) = __$CommandResultCopyWithImpl;
@override @useResult
$Res call({
 String? clientCommandId, CommandError? error, bool? replayed, String? resourceId, String? resourceType, dynamic result, CommandResultStatus? status, String? type
});


@override $CommandErrorCopyWith<$Res>? get error;

}
/// @nodoc
class __$CommandResultCopyWithImpl<$Res>
    implements _$CommandResultCopyWith<$Res> {
  __$CommandResultCopyWithImpl(this._self, this._then);

  final _CommandResult _self;
  final $Res Function(_CommandResult) _then;

/// Create a copy of CommandResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientCommandId = freezed,Object? error = freezed,Object? replayed = freezed,Object? resourceId = freezed,Object? resourceType = freezed,Object? result = freezed,Object? status = freezed,Object? type = freezed,}) {
  return _then(_CommandResult(
clientCommandId: freezed == clientCommandId ? _self.clientCommandId : clientCommandId // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as CommandError?,replayed: freezed == replayed ? _self.replayed : replayed // ignore: cast_nullable_to_non_nullable
as bool?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as String?,resourceType: freezed == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as dynamic,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommandResultStatus?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CommandResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommandErrorCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $CommandErrorCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}

// dart format on
