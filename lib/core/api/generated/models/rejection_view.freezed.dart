// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rejection_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RejectionView {

 DateTime? get decidedAt; String? get decidedByMembershipId; String? get decisionId; String? get reason;
/// Create a copy of RejectionView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RejectionViewCopyWith<RejectionView> get copyWith => _$RejectionViewCopyWithImpl<RejectionView>(this as RejectionView, _$identity);

  /// Serializes this RejectionView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RejectionView&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decidedByMembershipId, decidedByMembershipId) || other.decidedByMembershipId == decidedByMembershipId)&&(identical(other.decisionId, decisionId) || other.decisionId == decisionId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,decidedAt,decidedByMembershipId,decisionId,reason);

@override
String toString() {
  return 'RejectionView(decidedAt: $decidedAt, decidedByMembershipId: $decidedByMembershipId, decisionId: $decisionId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $RejectionViewCopyWith<$Res>  {
  factory $RejectionViewCopyWith(RejectionView value, $Res Function(RejectionView) _then) = _$RejectionViewCopyWithImpl;
@useResult
$Res call({
 DateTime? decidedAt, String? decidedByMembershipId, String? decisionId, String? reason
});




}
/// @nodoc
class _$RejectionViewCopyWithImpl<$Res>
    implements $RejectionViewCopyWith<$Res> {
  _$RejectionViewCopyWithImpl(this._self, this._then);

  final RejectionView _self;
  final $Res Function(RejectionView) _then;

/// Create a copy of RejectionView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? decidedAt = freezed,Object? decidedByMembershipId = freezed,Object? decisionId = freezed,Object? reason = freezed,}) {
  return _then(_self.copyWith(
decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedByMembershipId: freezed == decidedByMembershipId ? _self.decidedByMembershipId : decidedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,decisionId: freezed == decisionId ? _self.decisionId : decisionId // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RejectionView].
extension RejectionViewPatterns on RejectionView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RejectionView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RejectionView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RejectionView value)  $default,){
final _that = this;
switch (_that) {
case _RejectionView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RejectionView value)?  $default,){
final _that = this;
switch (_that) {
case _RejectionView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? decidedAt,  String? decidedByMembershipId,  String? decisionId,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RejectionView() when $default != null:
return $default(_that.decidedAt,_that.decidedByMembershipId,_that.decisionId,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? decidedAt,  String? decidedByMembershipId,  String? decisionId,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _RejectionView():
return $default(_that.decidedAt,_that.decidedByMembershipId,_that.decisionId,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? decidedAt,  String? decidedByMembershipId,  String? decisionId,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _RejectionView() when $default != null:
return $default(_that.decidedAt,_that.decidedByMembershipId,_that.decisionId,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RejectionView implements RejectionView {
  const _RejectionView({this.decidedAt, this.decidedByMembershipId, this.decisionId, this.reason});
  factory _RejectionView.fromJson(Map<String, dynamic> json) => _$RejectionViewFromJson(json);

@override final  DateTime? decidedAt;
@override final  String? decidedByMembershipId;
@override final  String? decisionId;
@override final  String? reason;

/// Create a copy of RejectionView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RejectionViewCopyWith<_RejectionView> get copyWith => __$RejectionViewCopyWithImpl<_RejectionView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RejectionViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RejectionView&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decidedByMembershipId, decidedByMembershipId) || other.decidedByMembershipId == decidedByMembershipId)&&(identical(other.decisionId, decisionId) || other.decisionId == decisionId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,decidedAt,decidedByMembershipId,decisionId,reason);

@override
String toString() {
  return 'RejectionView(decidedAt: $decidedAt, decidedByMembershipId: $decidedByMembershipId, decisionId: $decisionId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$RejectionViewCopyWith<$Res> implements $RejectionViewCopyWith<$Res> {
  factory _$RejectionViewCopyWith(_RejectionView value, $Res Function(_RejectionView) _then) = __$RejectionViewCopyWithImpl;
@override @useResult
$Res call({
 DateTime? decidedAt, String? decidedByMembershipId, String? decisionId, String? reason
});




}
/// @nodoc
class __$RejectionViewCopyWithImpl<$Res>
    implements _$RejectionViewCopyWith<$Res> {
  __$RejectionViewCopyWithImpl(this._self, this._then);

  final _RejectionView _self;
  final $Res Function(_RejectionView) _then;

/// Create a copy of RejectionView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? decidedAt = freezed,Object? decidedByMembershipId = freezed,Object? decisionId = freezed,Object? reason = freezed,}) {
  return _then(_RejectionView(
decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedByMembershipId: freezed == decidedByMembershipId ? _self.decidedByMembershipId : decidedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,decisionId: freezed == decisionId ? _self.decisionId : decisionId // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
