// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuditSummary {

 String? get action; String? get actorMembershipId; String? get actorType; DateTime? get occurredAt;
/// Create a copy of AuditSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditSummaryCopyWith<AuditSummary> get copyWith => _$AuditSummaryCopyWithImpl<AuditSummary>(this as AuditSummary, _$identity);

  /// Serializes this AuditSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditSummary&&(identical(other.action, action) || other.action == action)&&(identical(other.actorMembershipId, actorMembershipId) || other.actorMembershipId == actorMembershipId)&&(identical(other.actorType, actorType) || other.actorType == actorType)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,action,actorMembershipId,actorType,occurredAt);

@override
String toString() {
  return 'AuditSummary(action: $action, actorMembershipId: $actorMembershipId, actorType: $actorType, occurredAt: $occurredAt)';
}


}

/// @nodoc
abstract mixin class $AuditSummaryCopyWith<$Res>  {
  factory $AuditSummaryCopyWith(AuditSummary value, $Res Function(AuditSummary) _then) = _$AuditSummaryCopyWithImpl;
@useResult
$Res call({
 String? action, String? actorMembershipId, String? actorType, DateTime? occurredAt
});




}
/// @nodoc
class _$AuditSummaryCopyWithImpl<$Res>
    implements $AuditSummaryCopyWith<$Res> {
  _$AuditSummaryCopyWithImpl(this._self, this._then);

  final AuditSummary _self;
  final $Res Function(AuditSummary) _then;

/// Create a copy of AuditSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = freezed,Object? actorMembershipId = freezed,Object? actorType = freezed,Object? occurredAt = freezed,}) {
  return _then(_self.copyWith(
action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,actorMembershipId: freezed == actorMembershipId ? _self.actorMembershipId : actorMembershipId // ignore: cast_nullable_to_non_nullable
as String?,actorType: freezed == actorType ? _self.actorType : actorType // ignore: cast_nullable_to_non_nullable
as String?,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditSummary].
extension AuditSummaryPatterns on AuditSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditSummary value)  $default,){
final _that = this;
switch (_that) {
case _AuditSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditSummary value)?  $default,){
final _that = this;
switch (_that) {
case _AuditSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? action,  String? actorMembershipId,  String? actorType,  DateTime? occurredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditSummary() when $default != null:
return $default(_that.action,_that.actorMembershipId,_that.actorType,_that.occurredAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? action,  String? actorMembershipId,  String? actorType,  DateTime? occurredAt)  $default,) {final _that = this;
switch (_that) {
case _AuditSummary():
return $default(_that.action,_that.actorMembershipId,_that.actorType,_that.occurredAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? action,  String? actorMembershipId,  String? actorType,  DateTime? occurredAt)?  $default,) {final _that = this;
switch (_that) {
case _AuditSummary() when $default != null:
return $default(_that.action,_that.actorMembershipId,_that.actorType,_that.occurredAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditSummary implements AuditSummary {
  const _AuditSummary({this.action, this.actorMembershipId, this.actorType, this.occurredAt});
  factory _AuditSummary.fromJson(Map<String, dynamic> json) => _$AuditSummaryFromJson(json);

@override final  String? action;
@override final  String? actorMembershipId;
@override final  String? actorType;
@override final  DateTime? occurredAt;

/// Create a copy of AuditSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditSummaryCopyWith<_AuditSummary> get copyWith => __$AuditSummaryCopyWithImpl<_AuditSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditSummary&&(identical(other.action, action) || other.action == action)&&(identical(other.actorMembershipId, actorMembershipId) || other.actorMembershipId == actorMembershipId)&&(identical(other.actorType, actorType) || other.actorType == actorType)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,action,actorMembershipId,actorType,occurredAt);

@override
String toString() {
  return 'AuditSummary(action: $action, actorMembershipId: $actorMembershipId, actorType: $actorType, occurredAt: $occurredAt)';
}


}

/// @nodoc
abstract mixin class _$AuditSummaryCopyWith<$Res> implements $AuditSummaryCopyWith<$Res> {
  factory _$AuditSummaryCopyWith(_AuditSummary value, $Res Function(_AuditSummary) _then) = __$AuditSummaryCopyWithImpl;
@override @useResult
$Res call({
 String? action, String? actorMembershipId, String? actorType, DateTime? occurredAt
});




}
/// @nodoc
class __$AuditSummaryCopyWithImpl<$Res>
    implements _$AuditSummaryCopyWith<$Res> {
  __$AuditSummaryCopyWithImpl(this._self, this._then);

  final _AuditSummary _self;
  final $Res Function(_AuditSummary) _then;

/// Create a copy of AuditSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = freezed,Object? actorMembershipId = freezed,Object? actorType = freezed,Object? occurredAt = freezed,}) {
  return _then(_AuditSummary(
action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,actorMembershipId: freezed == actorMembershipId ? _self.actorMembershipId : actorMembershipId // ignore: cast_nullable_to_non_nullable
as String?,actorType: freezed == actorType ? _self.actorType : actorType // ignore: cast_nullable_to_non_nullable
as String?,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
