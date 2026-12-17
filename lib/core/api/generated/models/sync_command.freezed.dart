// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_command.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncCommand {

/// the device's id for this command: 8-128 letters, digits, <code>. _ : -</code>
 String? get clientCommandId;/// the version of the record the device last saw (updates, confirms, inspections)
 int? get expectedVersion;/// when the action happened on the device
 DateTime? get occurredAt;/// JSON object; see the operation description for its fields
 dynamic get payload; String? get type;
/// Create a copy of SyncCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncCommandCopyWith<SyncCommand> get copyWith => _$SyncCommandCopyWithImpl<SyncCommand>(this as SyncCommand, _$identity);

  /// Serializes this SyncCommand to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncCommand&&(identical(other.clientCommandId, clientCommandId) || other.clientCommandId == clientCommandId)&&(identical(other.expectedVersion, expectedVersion) || other.expectedVersion == expectedVersion)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&const DeepCollectionEquality().equals(other.payload, payload)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientCommandId,expectedVersion,occurredAt,const DeepCollectionEquality().hash(payload),type);

@override
String toString() {
  return 'SyncCommand(clientCommandId: $clientCommandId, expectedVersion: $expectedVersion, occurredAt: $occurredAt, payload: $payload, type: $type)';
}


}

/// @nodoc
abstract mixin class $SyncCommandCopyWith<$Res>  {
  factory $SyncCommandCopyWith(SyncCommand value, $Res Function(SyncCommand) _then) = _$SyncCommandCopyWithImpl;
@useResult
$Res call({
 String? clientCommandId, int? expectedVersion, DateTime? occurredAt, dynamic payload, String? type
});




}
/// @nodoc
class _$SyncCommandCopyWithImpl<$Res>
    implements $SyncCommandCopyWith<$Res> {
  _$SyncCommandCopyWithImpl(this._self, this._then);

  final SyncCommand _self;
  final $Res Function(SyncCommand) _then;

/// Create a copy of SyncCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientCommandId = freezed,Object? expectedVersion = freezed,Object? occurredAt = freezed,Object? payload = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
clientCommandId: freezed == clientCommandId ? _self.clientCommandId : clientCommandId // ignore: cast_nullable_to_non_nullable
as String?,expectedVersion: freezed == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as int?,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,payload: freezed == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as dynamic,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncCommand].
extension SyncCommandPatterns on SyncCommand {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncCommand value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncCommand() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncCommand value)  $default,){
final _that = this;
switch (_that) {
case _SyncCommand():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncCommand value)?  $default,){
final _that = this;
switch (_that) {
case _SyncCommand() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? clientCommandId,  int? expectedVersion,  DateTime? occurredAt,  dynamic payload,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncCommand() when $default != null:
return $default(_that.clientCommandId,_that.expectedVersion,_that.occurredAt,_that.payload,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? clientCommandId,  int? expectedVersion,  DateTime? occurredAt,  dynamic payload,  String? type)  $default,) {final _that = this;
switch (_that) {
case _SyncCommand():
return $default(_that.clientCommandId,_that.expectedVersion,_that.occurredAt,_that.payload,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? clientCommandId,  int? expectedVersion,  DateTime? occurredAt,  dynamic payload,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _SyncCommand() when $default != null:
return $default(_that.clientCommandId,_that.expectedVersion,_that.occurredAt,_that.payload,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncCommand implements SyncCommand {
  const _SyncCommand({this.clientCommandId, this.expectedVersion, this.occurredAt, this.payload, this.type});
  factory _SyncCommand.fromJson(Map<String, dynamic> json) => _$SyncCommandFromJson(json);

/// the device's id for this command: 8-128 letters, digits, <code>. _ : -</code>
@override final  String? clientCommandId;
/// the version of the record the device last saw (updates, confirms, inspections)
@override final  int? expectedVersion;
/// when the action happened on the device
@override final  DateTime? occurredAt;
/// JSON object; see the operation description for its fields
@override final  dynamic payload;
@override final  String? type;

/// Create a copy of SyncCommand
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncCommandCopyWith<_SyncCommand> get copyWith => __$SyncCommandCopyWithImpl<_SyncCommand>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncCommandToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncCommand&&(identical(other.clientCommandId, clientCommandId) || other.clientCommandId == clientCommandId)&&(identical(other.expectedVersion, expectedVersion) || other.expectedVersion == expectedVersion)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&const DeepCollectionEquality().equals(other.payload, payload)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientCommandId,expectedVersion,occurredAt,const DeepCollectionEquality().hash(payload),type);

@override
String toString() {
  return 'SyncCommand(clientCommandId: $clientCommandId, expectedVersion: $expectedVersion, occurredAt: $occurredAt, payload: $payload, type: $type)';
}


}

/// @nodoc
abstract mixin class _$SyncCommandCopyWith<$Res> implements $SyncCommandCopyWith<$Res> {
  factory _$SyncCommandCopyWith(_SyncCommand value, $Res Function(_SyncCommand) _then) = __$SyncCommandCopyWithImpl;
@override @useResult
$Res call({
 String? clientCommandId, int? expectedVersion, DateTime? occurredAt, dynamic payload, String? type
});




}
/// @nodoc
class __$SyncCommandCopyWithImpl<$Res>
    implements _$SyncCommandCopyWith<$Res> {
  __$SyncCommandCopyWithImpl(this._self, this._then);

  final _SyncCommand _self;
  final $Res Function(_SyncCommand) _then;

/// Create a copy of SyncCommand
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientCommandId = freezed,Object? expectedVersion = freezed,Object? occurredAt = freezed,Object? payload = freezed,Object? type = freezed,}) {
  return _then(_SyncCommand(
clientCommandId: freezed == clientCommandId ? _self.clientCommandId : clientCommandId // ignore: cast_nullable_to_non_nullable
as String?,expectedVersion: freezed == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as int?,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,payload: freezed == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as dynamic,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
