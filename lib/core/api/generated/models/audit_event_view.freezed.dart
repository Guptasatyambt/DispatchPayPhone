// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_event_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuditEventView {

 String? get action; String? get actorMembershipId; String? get actorType; String? get approverMembershipId; Map<String, AuditChange>? get changes; String? get correlationId; String? get id; String? get initiatorMembershipId; DateTime? get occurredAt; String? get resourceId; String? get resourceType; String? get source;
/// Create a copy of AuditEventView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditEventViewCopyWith<AuditEventView> get copyWith => _$AuditEventViewCopyWithImpl<AuditEventView>(this as AuditEventView, _$identity);

  /// Serializes this AuditEventView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditEventView&&(identical(other.action, action) || other.action == action)&&(identical(other.actorMembershipId, actorMembershipId) || other.actorMembershipId == actorMembershipId)&&(identical(other.actorType, actorType) || other.actorType == actorType)&&(identical(other.approverMembershipId, approverMembershipId) || other.approverMembershipId == approverMembershipId)&&const DeepCollectionEquality().equals(other.changes, changes)&&(identical(other.correlationId, correlationId) || other.correlationId == correlationId)&&(identical(other.id, id) || other.id == id)&&(identical(other.initiatorMembershipId, initiatorMembershipId) || other.initiatorMembershipId == initiatorMembershipId)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,action,actorMembershipId,actorType,approverMembershipId,const DeepCollectionEquality().hash(changes),correlationId,id,initiatorMembershipId,occurredAt,resourceId,resourceType,source);

@override
String toString() {
  return 'AuditEventView(action: $action, actorMembershipId: $actorMembershipId, actorType: $actorType, approverMembershipId: $approverMembershipId, changes: $changes, correlationId: $correlationId, id: $id, initiatorMembershipId: $initiatorMembershipId, occurredAt: $occurredAt, resourceId: $resourceId, resourceType: $resourceType, source: $source)';
}


}

/// @nodoc
abstract mixin class $AuditEventViewCopyWith<$Res>  {
  factory $AuditEventViewCopyWith(AuditEventView value, $Res Function(AuditEventView) _then) = _$AuditEventViewCopyWithImpl;
@useResult
$Res call({
 String? action, String? actorMembershipId, String? actorType, String? approverMembershipId, Map<String, AuditChange>? changes, String? correlationId, String? id, String? initiatorMembershipId, DateTime? occurredAt, String? resourceId, String? resourceType, String? source
});




}
/// @nodoc
class _$AuditEventViewCopyWithImpl<$Res>
    implements $AuditEventViewCopyWith<$Res> {
  _$AuditEventViewCopyWithImpl(this._self, this._then);

  final AuditEventView _self;
  final $Res Function(AuditEventView) _then;

/// Create a copy of AuditEventView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = freezed,Object? actorMembershipId = freezed,Object? actorType = freezed,Object? approverMembershipId = freezed,Object? changes = freezed,Object? correlationId = freezed,Object? id = freezed,Object? initiatorMembershipId = freezed,Object? occurredAt = freezed,Object? resourceId = freezed,Object? resourceType = freezed,Object? source = freezed,}) {
  return _then(_self.copyWith(
action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,actorMembershipId: freezed == actorMembershipId ? _self.actorMembershipId : actorMembershipId // ignore: cast_nullable_to_non_nullable
as String?,actorType: freezed == actorType ? _self.actorType : actorType // ignore: cast_nullable_to_non_nullable
as String?,approverMembershipId: freezed == approverMembershipId ? _self.approverMembershipId : approverMembershipId // ignore: cast_nullable_to_non_nullable
as String?,changes: freezed == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as Map<String, AuditChange>?,correlationId: freezed == correlationId ? _self.correlationId : correlationId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,initiatorMembershipId: freezed == initiatorMembershipId ? _self.initiatorMembershipId : initiatorMembershipId // ignore: cast_nullable_to_non_nullable
as String?,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as String?,resourceType: freezed == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditEventView].
extension AuditEventViewPatterns on AuditEventView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditEventView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditEventView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditEventView value)  $default,){
final _that = this;
switch (_that) {
case _AuditEventView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditEventView value)?  $default,){
final _that = this;
switch (_that) {
case _AuditEventView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? action,  String? actorMembershipId,  String? actorType,  String? approverMembershipId,  Map<String, AuditChange>? changes,  String? correlationId,  String? id,  String? initiatorMembershipId,  DateTime? occurredAt,  String? resourceId,  String? resourceType,  String? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditEventView() when $default != null:
return $default(_that.action,_that.actorMembershipId,_that.actorType,_that.approverMembershipId,_that.changes,_that.correlationId,_that.id,_that.initiatorMembershipId,_that.occurredAt,_that.resourceId,_that.resourceType,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? action,  String? actorMembershipId,  String? actorType,  String? approverMembershipId,  Map<String, AuditChange>? changes,  String? correlationId,  String? id,  String? initiatorMembershipId,  DateTime? occurredAt,  String? resourceId,  String? resourceType,  String? source)  $default,) {final _that = this;
switch (_that) {
case _AuditEventView():
return $default(_that.action,_that.actorMembershipId,_that.actorType,_that.approverMembershipId,_that.changes,_that.correlationId,_that.id,_that.initiatorMembershipId,_that.occurredAt,_that.resourceId,_that.resourceType,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? action,  String? actorMembershipId,  String? actorType,  String? approverMembershipId,  Map<String, AuditChange>? changes,  String? correlationId,  String? id,  String? initiatorMembershipId,  DateTime? occurredAt,  String? resourceId,  String? resourceType,  String? source)?  $default,) {final _that = this;
switch (_that) {
case _AuditEventView() when $default != null:
return $default(_that.action,_that.actorMembershipId,_that.actorType,_that.approverMembershipId,_that.changes,_that.correlationId,_that.id,_that.initiatorMembershipId,_that.occurredAt,_that.resourceId,_that.resourceType,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditEventView implements AuditEventView {
  const _AuditEventView({this.action, this.actorMembershipId, this.actorType, this.approverMembershipId, final  Map<String, AuditChange>? changes, this.correlationId, this.id, this.initiatorMembershipId, this.occurredAt, this.resourceId, this.resourceType, this.source}): _changes = changes;
  factory _AuditEventView.fromJson(Map<String, dynamic> json) => _$AuditEventViewFromJson(json);

@override final  String? action;
@override final  String? actorMembershipId;
@override final  String? actorType;
@override final  String? approverMembershipId;
 final  Map<String, AuditChange>? _changes;
@override Map<String, AuditChange>? get changes {
  final value = _changes;
  if (value == null) return null;
  if (_changes is EqualUnmodifiableMapView) return _changes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String? correlationId;
@override final  String? id;
@override final  String? initiatorMembershipId;
@override final  DateTime? occurredAt;
@override final  String? resourceId;
@override final  String? resourceType;
@override final  String? source;

/// Create a copy of AuditEventView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditEventViewCopyWith<_AuditEventView> get copyWith => __$AuditEventViewCopyWithImpl<_AuditEventView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditEventViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditEventView&&(identical(other.action, action) || other.action == action)&&(identical(other.actorMembershipId, actorMembershipId) || other.actorMembershipId == actorMembershipId)&&(identical(other.actorType, actorType) || other.actorType == actorType)&&(identical(other.approverMembershipId, approverMembershipId) || other.approverMembershipId == approverMembershipId)&&const DeepCollectionEquality().equals(other._changes, _changes)&&(identical(other.correlationId, correlationId) || other.correlationId == correlationId)&&(identical(other.id, id) || other.id == id)&&(identical(other.initiatorMembershipId, initiatorMembershipId) || other.initiatorMembershipId == initiatorMembershipId)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,action,actorMembershipId,actorType,approverMembershipId,const DeepCollectionEquality().hash(_changes),correlationId,id,initiatorMembershipId,occurredAt,resourceId,resourceType,source);

@override
String toString() {
  return 'AuditEventView(action: $action, actorMembershipId: $actorMembershipId, actorType: $actorType, approverMembershipId: $approverMembershipId, changes: $changes, correlationId: $correlationId, id: $id, initiatorMembershipId: $initiatorMembershipId, occurredAt: $occurredAt, resourceId: $resourceId, resourceType: $resourceType, source: $source)';
}


}

/// @nodoc
abstract mixin class _$AuditEventViewCopyWith<$Res> implements $AuditEventViewCopyWith<$Res> {
  factory _$AuditEventViewCopyWith(_AuditEventView value, $Res Function(_AuditEventView) _then) = __$AuditEventViewCopyWithImpl;
@override @useResult
$Res call({
 String? action, String? actorMembershipId, String? actorType, String? approverMembershipId, Map<String, AuditChange>? changes, String? correlationId, String? id, String? initiatorMembershipId, DateTime? occurredAt, String? resourceId, String? resourceType, String? source
});




}
/// @nodoc
class __$AuditEventViewCopyWithImpl<$Res>
    implements _$AuditEventViewCopyWith<$Res> {
  __$AuditEventViewCopyWithImpl(this._self, this._then);

  final _AuditEventView _self;
  final $Res Function(_AuditEventView) _then;

/// Create a copy of AuditEventView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = freezed,Object? actorMembershipId = freezed,Object? actorType = freezed,Object? approverMembershipId = freezed,Object? changes = freezed,Object? correlationId = freezed,Object? id = freezed,Object? initiatorMembershipId = freezed,Object? occurredAt = freezed,Object? resourceId = freezed,Object? resourceType = freezed,Object? source = freezed,}) {
  return _then(_AuditEventView(
action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,actorMembershipId: freezed == actorMembershipId ? _self.actorMembershipId : actorMembershipId // ignore: cast_nullable_to_non_nullable
as String?,actorType: freezed == actorType ? _self.actorType : actorType // ignore: cast_nullable_to_non_nullable
as String?,approverMembershipId: freezed == approverMembershipId ? _self.approverMembershipId : approverMembershipId // ignore: cast_nullable_to_non_nullable
as String?,changes: freezed == changes ? _self._changes : changes // ignore: cast_nullable_to_non_nullable
as Map<String, AuditChange>?,correlationId: freezed == correlationId ? _self.correlationId : correlationId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,initiatorMembershipId: freezed == initiatorMembershipId ? _self.initiatorMembershipId : initiatorMembershipId // ignore: cast_nullable_to_non_nullable
as String?,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as String?,resourceType: freezed == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
