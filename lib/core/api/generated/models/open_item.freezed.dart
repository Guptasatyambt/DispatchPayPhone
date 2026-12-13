// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenItem {

 List<Candidate>? get candidates; String? get field;/// raised by Spring's checks of the slots (recomputed on every revision), not by.
///                    the extraction.
 bool? get fromCheck;/// <code>PICK</code>: choose one of <code>candidates</code>; <code>VALUE</code>: say or type a value;.
///                    <code>RESTATE</code>: cannot be fixed here, cancel and speak again or enter manually.
 String? get kind;/// the words heard, if any
 String? get mention;/// why it is open, e.g. <code>MULTIPLE_MATCHES</code>, <code>NOT_FOUND</code>, <code>MISSING</code>,.
///                    <code>CONFIRM_UNIT</code>, or the extraction's ambiguity reason.
 String? get reason;/// a candidate id offered first (e.g. the product's base unit)
 String? get suggested;
/// Create a copy of OpenItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenItemCopyWith<OpenItem> get copyWith => _$OpenItemCopyWithImpl<OpenItem>(this as OpenItem, _$identity);

  /// Serializes this OpenItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenItem&&const DeepCollectionEquality().equals(other.candidates, candidates)&&(identical(other.field, field) || other.field == field)&&(identical(other.fromCheck, fromCheck) || other.fromCheck == fromCheck)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.mention, mention) || other.mention == mention)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.suggested, suggested) || other.suggested == suggested));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(candidates),field,fromCheck,kind,mention,reason,suggested);

@override
String toString() {
  return 'OpenItem(candidates: $candidates, field: $field, fromCheck: $fromCheck, kind: $kind, mention: $mention, reason: $reason, suggested: $suggested)';
}


}

/// @nodoc
abstract mixin class $OpenItemCopyWith<$Res>  {
  factory $OpenItemCopyWith(OpenItem value, $Res Function(OpenItem) _then) = _$OpenItemCopyWithImpl;
@useResult
$Res call({
 List<Candidate>? candidates, String? field, bool? fromCheck, String? kind, String? mention, String? reason, String? suggested
});




}
/// @nodoc
class _$OpenItemCopyWithImpl<$Res>
    implements $OpenItemCopyWith<$Res> {
  _$OpenItemCopyWithImpl(this._self, this._then);

  final OpenItem _self;
  final $Res Function(OpenItem) _then;

/// Create a copy of OpenItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? candidates = freezed,Object? field = freezed,Object? fromCheck = freezed,Object? kind = freezed,Object? mention = freezed,Object? reason = freezed,Object? suggested = freezed,}) {
  return _then(_self.copyWith(
candidates: freezed == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<Candidate>?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,fromCheck: freezed == fromCheck ? _self.fromCheck : fromCheck // ignore: cast_nullable_to_non_nullable
as bool?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,mention: freezed == mention ? _self.mention : mention // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,suggested: freezed == suggested ? _self.suggested : suggested // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OpenItem].
extension OpenItemPatterns on OpenItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenItem value)  $default,){
final _that = this;
switch (_that) {
case _OpenItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenItem value)?  $default,){
final _that = this;
switch (_that) {
case _OpenItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Candidate>? candidates,  String? field,  bool? fromCheck,  String? kind,  String? mention,  String? reason,  String? suggested)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenItem() when $default != null:
return $default(_that.candidates,_that.field,_that.fromCheck,_that.kind,_that.mention,_that.reason,_that.suggested);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Candidate>? candidates,  String? field,  bool? fromCheck,  String? kind,  String? mention,  String? reason,  String? suggested)  $default,) {final _that = this;
switch (_that) {
case _OpenItem():
return $default(_that.candidates,_that.field,_that.fromCheck,_that.kind,_that.mention,_that.reason,_that.suggested);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Candidate>? candidates,  String? field,  bool? fromCheck,  String? kind,  String? mention,  String? reason,  String? suggested)?  $default,) {final _that = this;
switch (_that) {
case _OpenItem() when $default != null:
return $default(_that.candidates,_that.field,_that.fromCheck,_that.kind,_that.mention,_that.reason,_that.suggested);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpenItem implements OpenItem {
  const _OpenItem({final  List<Candidate>? candidates, this.field, this.fromCheck, this.kind, this.mention, this.reason, this.suggested}): _candidates = candidates;
  factory _OpenItem.fromJson(Map<String, dynamic> json) => _$OpenItemFromJson(json);

 final  List<Candidate>? _candidates;
@override List<Candidate>? get candidates {
  final value = _candidates;
  if (value == null) return null;
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? field;
/// raised by Spring's checks of the slots (recomputed on every revision), not by.
///                    the extraction.
@override final  bool? fromCheck;
/// <code>PICK</code>: choose one of <code>candidates</code>; <code>VALUE</code>: say or type a value;.
///                    <code>RESTATE</code>: cannot be fixed here, cancel and speak again or enter manually.
@override final  String? kind;
/// the words heard, if any
@override final  String? mention;
/// why it is open, e.g. <code>MULTIPLE_MATCHES</code>, <code>NOT_FOUND</code>, <code>MISSING</code>,.
///                    <code>CONFIRM_UNIT</code>, or the extraction's ambiguity reason.
@override final  String? reason;
/// a candidate id offered first (e.g. the product's base unit)
@override final  String? suggested;

/// Create a copy of OpenItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenItemCopyWith<_OpenItem> get copyWith => __$OpenItemCopyWithImpl<_OpenItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpenItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenItem&&const DeepCollectionEquality().equals(other._candidates, _candidates)&&(identical(other.field, field) || other.field == field)&&(identical(other.fromCheck, fromCheck) || other.fromCheck == fromCheck)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.mention, mention) || other.mention == mention)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.suggested, suggested) || other.suggested == suggested));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_candidates),field,fromCheck,kind,mention,reason,suggested);

@override
String toString() {
  return 'OpenItem(candidates: $candidates, field: $field, fromCheck: $fromCheck, kind: $kind, mention: $mention, reason: $reason, suggested: $suggested)';
}


}

/// @nodoc
abstract mixin class _$OpenItemCopyWith<$Res> implements $OpenItemCopyWith<$Res> {
  factory _$OpenItemCopyWith(_OpenItem value, $Res Function(_OpenItem) _then) = __$OpenItemCopyWithImpl;
@override @useResult
$Res call({
 List<Candidate>? candidates, String? field, bool? fromCheck, String? kind, String? mention, String? reason, String? suggested
});




}
/// @nodoc
class __$OpenItemCopyWithImpl<$Res>
    implements _$OpenItemCopyWith<$Res> {
  __$OpenItemCopyWithImpl(this._self, this._then);

  final _OpenItem _self;
  final $Res Function(_OpenItem) _then;

/// Create a copy of OpenItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? candidates = freezed,Object? field = freezed,Object? fromCheck = freezed,Object? kind = freezed,Object? mention = freezed,Object? reason = freezed,Object? suggested = freezed,}) {
  return _then(_OpenItem(
candidates: freezed == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<Candidate>?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,fromCheck: freezed == fromCheck ? _self.fromCheck : fromCheck // ignore: cast_nullable_to_non_nullable
as bool?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,mention: freezed == mention ? _self.mention : mention // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,suggested: freezed == suggested ? _self.suggested : suggested // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
