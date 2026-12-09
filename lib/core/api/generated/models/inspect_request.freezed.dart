// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inspect_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InspectRequest {

 int get version;/// one of {@link CreditNoteDecision CreditNoteDecision}; unchanged when omitted
 String? get creditNoteDecision; List<InspectionLineRequest>? get lines; String? get note;
/// Create a copy of InspectRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InspectRequestCopyWith<InspectRequest> get copyWith => _$InspectRequestCopyWithImpl<InspectRequest>(this as InspectRequest, _$identity);

  /// Serializes this InspectRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InspectRequest&&(identical(other.version, version) || other.version == version)&&(identical(other.creditNoteDecision, creditNoteDecision) || other.creditNoteDecision == creditNoteDecision)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,creditNoteDecision,const DeepCollectionEquality().hash(lines),note);

@override
String toString() {
  return 'InspectRequest(version: $version, creditNoteDecision: $creditNoteDecision, lines: $lines, note: $note)';
}


}

/// @nodoc
abstract mixin class $InspectRequestCopyWith<$Res>  {
  factory $InspectRequestCopyWith(InspectRequest value, $Res Function(InspectRequest) _then) = _$InspectRequestCopyWithImpl;
@useResult
$Res call({
 int version, String? creditNoteDecision, List<InspectionLineRequest>? lines, String? note
});




}
/// @nodoc
class _$InspectRequestCopyWithImpl<$Res>
    implements $InspectRequestCopyWith<$Res> {
  _$InspectRequestCopyWithImpl(this._self, this._then);

  final InspectRequest _self;
  final $Res Function(InspectRequest) _then;

/// Create a copy of InspectRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? creditNoteDecision = freezed,Object? lines = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,creditNoteDecision: freezed == creditNoteDecision ? _self.creditNoteDecision : creditNoteDecision // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InspectionLineRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InspectRequest].
extension InspectRequestPatterns on InspectRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InspectRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InspectRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InspectRequest value)  $default,){
final _that = this;
switch (_that) {
case _InspectRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InspectRequest value)?  $default,){
final _that = this;
switch (_that) {
case _InspectRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  String? creditNoteDecision,  List<InspectionLineRequest>? lines,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InspectRequest() when $default != null:
return $default(_that.version,_that.creditNoteDecision,_that.lines,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  String? creditNoteDecision,  List<InspectionLineRequest>? lines,  String? note)  $default,) {final _that = this;
switch (_that) {
case _InspectRequest():
return $default(_that.version,_that.creditNoteDecision,_that.lines,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  String? creditNoteDecision,  List<InspectionLineRequest>? lines,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _InspectRequest() when $default != null:
return $default(_that.version,_that.creditNoteDecision,_that.lines,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InspectRequest implements InspectRequest {
  const _InspectRequest({required this.version, this.creditNoteDecision, final  List<InspectionLineRequest>? lines, this.note}): _lines = lines;
  factory _InspectRequest.fromJson(Map<String, dynamic> json) => _$InspectRequestFromJson(json);

@override final  int version;
/// one of {@link CreditNoteDecision CreditNoteDecision}; unchanged when omitted
@override final  String? creditNoteDecision;
 final  List<InspectionLineRequest>? _lines;
@override List<InspectionLineRequest>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;

/// Create a copy of InspectRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InspectRequestCopyWith<_InspectRequest> get copyWith => __$InspectRequestCopyWithImpl<_InspectRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InspectRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InspectRequest&&(identical(other.version, version) || other.version == version)&&(identical(other.creditNoteDecision, creditNoteDecision) || other.creditNoteDecision == creditNoteDecision)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,creditNoteDecision,const DeepCollectionEquality().hash(_lines),note);

@override
String toString() {
  return 'InspectRequest(version: $version, creditNoteDecision: $creditNoteDecision, lines: $lines, note: $note)';
}


}

/// @nodoc
abstract mixin class _$InspectRequestCopyWith<$Res> implements $InspectRequestCopyWith<$Res> {
  factory _$InspectRequestCopyWith(_InspectRequest value, $Res Function(_InspectRequest) _then) = __$InspectRequestCopyWithImpl;
@override @useResult
$Res call({
 int version, String? creditNoteDecision, List<InspectionLineRequest>? lines, String? note
});




}
/// @nodoc
class __$InspectRequestCopyWithImpl<$Res>
    implements _$InspectRequestCopyWith<$Res> {
  __$InspectRequestCopyWithImpl(this._self, this._then);

  final _InspectRequest _self;
  final $Res Function(_InspectRequest) _then;

/// Create a copy of InspectRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? creditNoteDecision = freezed,Object? lines = freezed,Object? note = freezed,}) {
  return _then(_InspectRequest(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,creditNoteDecision: freezed == creditNoteDecision ? _self.creditNoteDecision : creditNoteDecision // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<InspectionLineRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
