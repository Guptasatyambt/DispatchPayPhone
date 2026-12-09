// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_cancellation_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchCancellationView {

 DateTime? get cancelledAt; String? get cancelledByMembershipId; String? get note; DispatchCancellationViewReason? get reason;
/// Create a copy of DispatchCancellationView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchCancellationViewCopyWith<DispatchCancellationView> get copyWith => _$DispatchCancellationViewCopyWithImpl<DispatchCancellationView>(this as DispatchCancellationView, _$identity);

  /// Serializes this DispatchCancellationView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchCancellationView&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.cancelledByMembershipId, cancelledByMembershipId) || other.cancelledByMembershipId == cancelledByMembershipId)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cancelledAt,cancelledByMembershipId,note,reason);

@override
String toString() {
  return 'DispatchCancellationView(cancelledAt: $cancelledAt, cancelledByMembershipId: $cancelledByMembershipId, note: $note, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $DispatchCancellationViewCopyWith<$Res>  {
  factory $DispatchCancellationViewCopyWith(DispatchCancellationView value, $Res Function(DispatchCancellationView) _then) = _$DispatchCancellationViewCopyWithImpl;
@useResult
$Res call({
 DateTime? cancelledAt, String? cancelledByMembershipId, String? note, DispatchCancellationViewReason? reason
});




}
/// @nodoc
class _$DispatchCancellationViewCopyWithImpl<$Res>
    implements $DispatchCancellationViewCopyWith<$Res> {
  _$DispatchCancellationViewCopyWithImpl(this._self, this._then);

  final DispatchCancellationView _self;
  final $Res Function(DispatchCancellationView) _then;

/// Create a copy of DispatchCancellationView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cancelledAt = freezed,Object? cancelledByMembershipId = freezed,Object? note = freezed,Object? reason = freezed,}) {
  return _then(_self.copyWith(
cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledByMembershipId: freezed == cancelledByMembershipId ? _self.cancelledByMembershipId : cancelledByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as DispatchCancellationViewReason?,
  ));
}

}


/// Adds pattern-matching-related methods to [DispatchCancellationView].
extension DispatchCancellationViewPatterns on DispatchCancellationView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchCancellationView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchCancellationView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchCancellationView value)  $default,){
final _that = this;
switch (_that) {
case _DispatchCancellationView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchCancellationView value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchCancellationView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? cancelledAt,  String? cancelledByMembershipId,  String? note,  DispatchCancellationViewReason? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchCancellationView() when $default != null:
return $default(_that.cancelledAt,_that.cancelledByMembershipId,_that.note,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? cancelledAt,  String? cancelledByMembershipId,  String? note,  DispatchCancellationViewReason? reason)  $default,) {final _that = this;
switch (_that) {
case _DispatchCancellationView():
return $default(_that.cancelledAt,_that.cancelledByMembershipId,_that.note,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? cancelledAt,  String? cancelledByMembershipId,  String? note,  DispatchCancellationViewReason? reason)?  $default,) {final _that = this;
switch (_that) {
case _DispatchCancellationView() when $default != null:
return $default(_that.cancelledAt,_that.cancelledByMembershipId,_that.note,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchCancellationView implements DispatchCancellationView {
  const _DispatchCancellationView({this.cancelledAt, this.cancelledByMembershipId, this.note, this.reason});
  factory _DispatchCancellationView.fromJson(Map<String, dynamic> json) => _$DispatchCancellationViewFromJson(json);

@override final  DateTime? cancelledAt;
@override final  String? cancelledByMembershipId;
@override final  String? note;
@override final  DispatchCancellationViewReason? reason;

/// Create a copy of DispatchCancellationView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchCancellationViewCopyWith<_DispatchCancellationView> get copyWith => __$DispatchCancellationViewCopyWithImpl<_DispatchCancellationView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchCancellationViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchCancellationView&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.cancelledByMembershipId, cancelledByMembershipId) || other.cancelledByMembershipId == cancelledByMembershipId)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cancelledAt,cancelledByMembershipId,note,reason);

@override
String toString() {
  return 'DispatchCancellationView(cancelledAt: $cancelledAt, cancelledByMembershipId: $cancelledByMembershipId, note: $note, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$DispatchCancellationViewCopyWith<$Res> implements $DispatchCancellationViewCopyWith<$Res> {
  factory _$DispatchCancellationViewCopyWith(_DispatchCancellationView value, $Res Function(_DispatchCancellationView) _then) = __$DispatchCancellationViewCopyWithImpl;
@override @useResult
$Res call({
 DateTime? cancelledAt, String? cancelledByMembershipId, String? note, DispatchCancellationViewReason? reason
});




}
/// @nodoc
class __$DispatchCancellationViewCopyWithImpl<$Res>
    implements _$DispatchCancellationViewCopyWith<$Res> {
  __$DispatchCancellationViewCopyWithImpl(this._self, this._then);

  final _DispatchCancellationView _self;
  final $Res Function(_DispatchCancellationView) _then;

/// Create a copy of DispatchCancellationView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cancelledAt = freezed,Object? cancelledByMembershipId = freezed,Object? note = freezed,Object? reason = freezed,}) {
  return _then(_DispatchCancellationView(
cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledByMembershipId: freezed == cancelledByMembershipId ? _self.cancelledByMembershipId : cancelledByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as DispatchCancellationViewReason?,
  ));
}


}

// dart format on
