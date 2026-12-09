// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reversal_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReversalView {

 String? get id; List<ReversalLineView>? get lines; String? get note; ReversalViewReason? get reason; DateTime? get reversedAt; String? get reversedByMembershipId;
/// Create a copy of ReversalView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReversalViewCopyWith<ReversalView> get copyWith => _$ReversalViewCopyWithImpl<ReversalView>(this as ReversalView, _$identity);

  /// Serializes this ReversalView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReversalView&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reversedAt, reversedAt) || other.reversedAt == reversedAt)&&(identical(other.reversedByMembershipId, reversedByMembershipId) || other.reversedByMembershipId == reversedByMembershipId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(lines),note,reason,reversedAt,reversedByMembershipId);

@override
String toString() {
  return 'ReversalView(id: $id, lines: $lines, note: $note, reason: $reason, reversedAt: $reversedAt, reversedByMembershipId: $reversedByMembershipId)';
}


}

/// @nodoc
abstract mixin class $ReversalViewCopyWith<$Res>  {
  factory $ReversalViewCopyWith(ReversalView value, $Res Function(ReversalView) _then) = _$ReversalViewCopyWithImpl;
@useResult
$Res call({
 String? id, List<ReversalLineView>? lines, String? note, ReversalViewReason? reason, DateTime? reversedAt, String? reversedByMembershipId
});




}
/// @nodoc
class _$ReversalViewCopyWithImpl<$Res>
    implements $ReversalViewCopyWith<$Res> {
  _$ReversalViewCopyWithImpl(this._self, this._then);

  final ReversalView _self;
  final $Res Function(ReversalView) _then;

/// Create a copy of ReversalView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? reason = freezed,Object? reversedAt = freezed,Object? reversedByMembershipId = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<ReversalLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as ReversalViewReason?,reversedAt: freezed == reversedAt ? _self.reversedAt : reversedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reversedByMembershipId: freezed == reversedByMembershipId ? _self.reversedByMembershipId : reversedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReversalView].
extension ReversalViewPatterns on ReversalView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReversalView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReversalView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReversalView value)  $default,){
final _that = this;
switch (_that) {
case _ReversalView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReversalView value)?  $default,){
final _that = this;
switch (_that) {
case _ReversalView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  List<ReversalLineView>? lines,  String? note,  ReversalViewReason? reason,  DateTime? reversedAt,  String? reversedByMembershipId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReversalView() when $default != null:
return $default(_that.id,_that.lines,_that.note,_that.reason,_that.reversedAt,_that.reversedByMembershipId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  List<ReversalLineView>? lines,  String? note,  ReversalViewReason? reason,  DateTime? reversedAt,  String? reversedByMembershipId)  $default,) {final _that = this;
switch (_that) {
case _ReversalView():
return $default(_that.id,_that.lines,_that.note,_that.reason,_that.reversedAt,_that.reversedByMembershipId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  List<ReversalLineView>? lines,  String? note,  ReversalViewReason? reason,  DateTime? reversedAt,  String? reversedByMembershipId)?  $default,) {final _that = this;
switch (_that) {
case _ReversalView() when $default != null:
return $default(_that.id,_that.lines,_that.note,_that.reason,_that.reversedAt,_that.reversedByMembershipId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReversalView implements ReversalView {
  const _ReversalView({this.id, final  List<ReversalLineView>? lines, this.note, this.reason, this.reversedAt, this.reversedByMembershipId}): _lines = lines;
  factory _ReversalView.fromJson(Map<String, dynamic> json) => _$ReversalViewFromJson(json);

@override final  String? id;
 final  List<ReversalLineView>? _lines;
@override List<ReversalLineView>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
@override final  ReversalViewReason? reason;
@override final  DateTime? reversedAt;
@override final  String? reversedByMembershipId;

/// Create a copy of ReversalView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReversalViewCopyWith<_ReversalView> get copyWith => __$ReversalViewCopyWithImpl<_ReversalView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReversalViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReversalView&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reversedAt, reversedAt) || other.reversedAt == reversedAt)&&(identical(other.reversedByMembershipId, reversedByMembershipId) || other.reversedByMembershipId == reversedByMembershipId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_lines),note,reason,reversedAt,reversedByMembershipId);

@override
String toString() {
  return 'ReversalView(id: $id, lines: $lines, note: $note, reason: $reason, reversedAt: $reversedAt, reversedByMembershipId: $reversedByMembershipId)';
}


}

/// @nodoc
abstract mixin class _$ReversalViewCopyWith<$Res> implements $ReversalViewCopyWith<$Res> {
  factory _$ReversalViewCopyWith(_ReversalView value, $Res Function(_ReversalView) _then) = __$ReversalViewCopyWithImpl;
@override @useResult
$Res call({
 String? id, List<ReversalLineView>? lines, String? note, ReversalViewReason? reason, DateTime? reversedAt, String? reversedByMembershipId
});




}
/// @nodoc
class __$ReversalViewCopyWithImpl<$Res>
    implements _$ReversalViewCopyWith<$Res> {
  __$ReversalViewCopyWithImpl(this._self, this._then);

  final _ReversalView _self;
  final $Res Function(_ReversalView) _then;

/// Create a copy of ReversalView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? reason = freezed,Object? reversedAt = freezed,Object? reversedByMembershipId = freezed,}) {
  return _then(_ReversalView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<ReversalLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as ReversalViewReason?,reversedAt: freezed == reversedAt ? _self.reversedAt : reversedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reversedByMembershipId: freezed == reversedByMembershipId ? _self.reversedByMembershipId : reversedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
