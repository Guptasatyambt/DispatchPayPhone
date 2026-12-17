// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attempt_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttemptView {

 int? get attempt; DateTime? get attemptedAt; String? get error; String? get outcome; String? get providerMessageId; String? get providerStatus;
/// Create a copy of AttemptView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttemptViewCopyWith<AttemptView> get copyWith => _$AttemptViewCopyWithImpl<AttemptView>(this as AttemptView, _$identity);

  /// Serializes this AttemptView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttemptView&&(identical(other.attempt, attempt) || other.attempt == attempt)&&(identical(other.attemptedAt, attemptedAt) || other.attemptedAt == attemptedAt)&&(identical(other.error, error) || other.error == error)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.providerMessageId, providerMessageId) || other.providerMessageId == providerMessageId)&&(identical(other.providerStatus, providerStatus) || other.providerStatus == providerStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attempt,attemptedAt,error,outcome,providerMessageId,providerStatus);

@override
String toString() {
  return 'AttemptView(attempt: $attempt, attemptedAt: $attemptedAt, error: $error, outcome: $outcome, providerMessageId: $providerMessageId, providerStatus: $providerStatus)';
}


}

/// @nodoc
abstract mixin class $AttemptViewCopyWith<$Res>  {
  factory $AttemptViewCopyWith(AttemptView value, $Res Function(AttemptView) _then) = _$AttemptViewCopyWithImpl;
@useResult
$Res call({
 int? attempt, DateTime? attemptedAt, String? error, String? outcome, String? providerMessageId, String? providerStatus
});




}
/// @nodoc
class _$AttemptViewCopyWithImpl<$Res>
    implements $AttemptViewCopyWith<$Res> {
  _$AttemptViewCopyWithImpl(this._self, this._then);

  final AttemptView _self;
  final $Res Function(AttemptView) _then;

/// Create a copy of AttemptView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attempt = freezed,Object? attemptedAt = freezed,Object? error = freezed,Object? outcome = freezed,Object? providerMessageId = freezed,Object? providerStatus = freezed,}) {
  return _then(_self.copyWith(
attempt: freezed == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int?,attemptedAt: freezed == attemptedAt ? _self.attemptedAt : attemptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,providerMessageId: freezed == providerMessageId ? _self.providerMessageId : providerMessageId // ignore: cast_nullable_to_non_nullable
as String?,providerStatus: freezed == providerStatus ? _self.providerStatus : providerStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AttemptView].
extension AttemptViewPatterns on AttemptView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttemptView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttemptView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttemptView value)  $default,){
final _that = this;
switch (_that) {
case _AttemptView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttemptView value)?  $default,){
final _that = this;
switch (_that) {
case _AttemptView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? attempt,  DateTime? attemptedAt,  String? error,  String? outcome,  String? providerMessageId,  String? providerStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttemptView() when $default != null:
return $default(_that.attempt,_that.attemptedAt,_that.error,_that.outcome,_that.providerMessageId,_that.providerStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? attempt,  DateTime? attemptedAt,  String? error,  String? outcome,  String? providerMessageId,  String? providerStatus)  $default,) {final _that = this;
switch (_that) {
case _AttemptView():
return $default(_that.attempt,_that.attemptedAt,_that.error,_that.outcome,_that.providerMessageId,_that.providerStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? attempt,  DateTime? attemptedAt,  String? error,  String? outcome,  String? providerMessageId,  String? providerStatus)?  $default,) {final _that = this;
switch (_that) {
case _AttemptView() when $default != null:
return $default(_that.attempt,_that.attemptedAt,_that.error,_that.outcome,_that.providerMessageId,_that.providerStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttemptView implements AttemptView {
  const _AttemptView({this.attempt, this.attemptedAt, this.error, this.outcome, this.providerMessageId, this.providerStatus});
  factory _AttemptView.fromJson(Map<String, dynamic> json) => _$AttemptViewFromJson(json);

@override final  int? attempt;
@override final  DateTime? attemptedAt;
@override final  String? error;
@override final  String? outcome;
@override final  String? providerMessageId;
@override final  String? providerStatus;

/// Create a copy of AttemptView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttemptViewCopyWith<_AttemptView> get copyWith => __$AttemptViewCopyWithImpl<_AttemptView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttemptViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttemptView&&(identical(other.attempt, attempt) || other.attempt == attempt)&&(identical(other.attemptedAt, attemptedAt) || other.attemptedAt == attemptedAt)&&(identical(other.error, error) || other.error == error)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.providerMessageId, providerMessageId) || other.providerMessageId == providerMessageId)&&(identical(other.providerStatus, providerStatus) || other.providerStatus == providerStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attempt,attemptedAt,error,outcome,providerMessageId,providerStatus);

@override
String toString() {
  return 'AttemptView(attempt: $attempt, attemptedAt: $attemptedAt, error: $error, outcome: $outcome, providerMessageId: $providerMessageId, providerStatus: $providerStatus)';
}


}

/// @nodoc
abstract mixin class _$AttemptViewCopyWith<$Res> implements $AttemptViewCopyWith<$Res> {
  factory _$AttemptViewCopyWith(_AttemptView value, $Res Function(_AttemptView) _then) = __$AttemptViewCopyWithImpl;
@override @useResult
$Res call({
 int? attempt, DateTime? attemptedAt, String? error, String? outcome, String? providerMessageId, String? providerStatus
});




}
/// @nodoc
class __$AttemptViewCopyWithImpl<$Res>
    implements _$AttemptViewCopyWith<$Res> {
  __$AttemptViewCopyWithImpl(this._self, this._then);

  final _AttemptView _self;
  final $Res Function(_AttemptView) _then;

/// Create a copy of AttemptView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attempt = freezed,Object? attemptedAt = freezed,Object? error = freezed,Object? outcome = freezed,Object? providerMessageId = freezed,Object? providerStatus = freezed,}) {
  return _then(_AttemptView(
attempt: freezed == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int?,attemptedAt: freezed == attemptedAt ? _self.attemptedAt : attemptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,providerMessageId: freezed == providerMessageId ? _self.providerMessageId : providerMessageId // ignore: cast_nullable_to_non_nullable
as String?,providerStatus: freezed == providerStatus ? _self.providerStatus : providerStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
