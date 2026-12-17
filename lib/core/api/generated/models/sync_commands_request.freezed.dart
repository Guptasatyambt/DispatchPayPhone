// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_commands_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncCommandsRequest {

 List<SyncCommand> get commands;
/// Create a copy of SyncCommandsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncCommandsRequestCopyWith<SyncCommandsRequest> get copyWith => _$SyncCommandsRequestCopyWithImpl<SyncCommandsRequest>(this as SyncCommandsRequest, _$identity);

  /// Serializes this SyncCommandsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncCommandsRequest&&const DeepCollectionEquality().equals(other.commands, commands));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(commands));

@override
String toString() {
  return 'SyncCommandsRequest(commands: $commands)';
}


}

/// @nodoc
abstract mixin class $SyncCommandsRequestCopyWith<$Res>  {
  factory $SyncCommandsRequestCopyWith(SyncCommandsRequest value, $Res Function(SyncCommandsRequest) _then) = _$SyncCommandsRequestCopyWithImpl;
@useResult
$Res call({
 List<SyncCommand> commands
});




}
/// @nodoc
class _$SyncCommandsRequestCopyWithImpl<$Res>
    implements $SyncCommandsRequestCopyWith<$Res> {
  _$SyncCommandsRequestCopyWithImpl(this._self, this._then);

  final SyncCommandsRequest _self;
  final $Res Function(SyncCommandsRequest) _then;

/// Create a copy of SyncCommandsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? commands = null,}) {
  return _then(_self.copyWith(
commands: null == commands ? _self.commands : commands // ignore: cast_nullable_to_non_nullable
as List<SyncCommand>,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncCommandsRequest].
extension SyncCommandsRequestPatterns on SyncCommandsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncCommandsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncCommandsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncCommandsRequest value)  $default,){
final _that = this;
switch (_that) {
case _SyncCommandsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncCommandsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SyncCommandsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SyncCommand> commands)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncCommandsRequest() when $default != null:
return $default(_that.commands);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SyncCommand> commands)  $default,) {final _that = this;
switch (_that) {
case _SyncCommandsRequest():
return $default(_that.commands);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SyncCommand> commands)?  $default,) {final _that = this;
switch (_that) {
case _SyncCommandsRequest() when $default != null:
return $default(_that.commands);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncCommandsRequest implements SyncCommandsRequest {
  const _SyncCommandsRequest({required final  List<SyncCommand> commands}): _commands = commands;
  factory _SyncCommandsRequest.fromJson(Map<String, dynamic> json) => _$SyncCommandsRequestFromJson(json);

 final  List<SyncCommand> _commands;
@override List<SyncCommand> get commands {
  if (_commands is EqualUnmodifiableListView) return _commands;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commands);
}


/// Create a copy of SyncCommandsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncCommandsRequestCopyWith<_SyncCommandsRequest> get copyWith => __$SyncCommandsRequestCopyWithImpl<_SyncCommandsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncCommandsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncCommandsRequest&&const DeepCollectionEquality().equals(other._commands, _commands));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_commands));

@override
String toString() {
  return 'SyncCommandsRequest(commands: $commands)';
}


}

/// @nodoc
abstract mixin class _$SyncCommandsRequestCopyWith<$Res> implements $SyncCommandsRequestCopyWith<$Res> {
  factory _$SyncCommandsRequestCopyWith(_SyncCommandsRequest value, $Res Function(_SyncCommandsRequest) _then) = __$SyncCommandsRequestCopyWithImpl;
@override @useResult
$Res call({
 List<SyncCommand> commands
});




}
/// @nodoc
class __$SyncCommandsRequestCopyWithImpl<$Res>
    implements _$SyncCommandsRequestCopyWith<$Res> {
  __$SyncCommandsRequestCopyWithImpl(this._self, this._then);

  final _SyncCommandsRequest _self;
  final $Res Function(_SyncCommandsRequest) _then;

/// Create a copy of SyncCommandsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? commands = null,}) {
  return _then(_SyncCommandsRequest(
commands: null == commands ? _self._commands : commands // ignore: cast_nullable_to_non_nullable
as List<SyncCommand>,
  ));
}


}

// dart format on
