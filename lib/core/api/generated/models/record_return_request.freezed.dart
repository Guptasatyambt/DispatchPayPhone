// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'record_return_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecordReturnRequest {

 String get dispatchId;/// one of {@link CreditNoteDecision CreditNoteDecision}; <code>PENDING</code> when omitted
 String? get creditNoteDecision; String? get id; List<ReturnLineRequest>? get lines; String? get note;
/// Create a copy of RecordReturnRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordReturnRequestCopyWith<RecordReturnRequest> get copyWith => _$RecordReturnRequestCopyWithImpl<RecordReturnRequest>(this as RecordReturnRequest, _$identity);

  /// Serializes this RecordReturnRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordReturnRequest&&(identical(other.dispatchId, dispatchId) || other.dispatchId == dispatchId)&&(identical(other.creditNoteDecision, creditNoteDecision) || other.creditNoteDecision == creditNoteDecision)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dispatchId,creditNoteDecision,id,const DeepCollectionEquality().hash(lines),note);

@override
String toString() {
  return 'RecordReturnRequest(dispatchId: $dispatchId, creditNoteDecision: $creditNoteDecision, id: $id, lines: $lines, note: $note)';
}


}

/// @nodoc
abstract mixin class $RecordReturnRequestCopyWith<$Res>  {
  factory $RecordReturnRequestCopyWith(RecordReturnRequest value, $Res Function(RecordReturnRequest) _then) = _$RecordReturnRequestCopyWithImpl;
@useResult
$Res call({
 String dispatchId, String? creditNoteDecision, String? id, List<ReturnLineRequest>? lines, String? note
});




}
/// @nodoc
class _$RecordReturnRequestCopyWithImpl<$Res>
    implements $RecordReturnRequestCopyWith<$Res> {
  _$RecordReturnRequestCopyWithImpl(this._self, this._then);

  final RecordReturnRequest _self;
  final $Res Function(RecordReturnRequest) _then;

/// Create a copy of RecordReturnRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dispatchId = null,Object? creditNoteDecision = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
dispatchId: null == dispatchId ? _self.dispatchId : dispatchId // ignore: cast_nullable_to_non_nullable
as String,creditNoteDecision: freezed == creditNoteDecision ? _self.creditNoteDecision : creditNoteDecision // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<ReturnLineRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordReturnRequest].
extension RecordReturnRequestPatterns on RecordReturnRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordReturnRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordReturnRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordReturnRequest value)  $default,){
final _that = this;
switch (_that) {
case _RecordReturnRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordReturnRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RecordReturnRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String dispatchId,  String? creditNoteDecision,  String? id,  List<ReturnLineRequest>? lines,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordReturnRequest() when $default != null:
return $default(_that.dispatchId,_that.creditNoteDecision,_that.id,_that.lines,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String dispatchId,  String? creditNoteDecision,  String? id,  List<ReturnLineRequest>? lines,  String? note)  $default,) {final _that = this;
switch (_that) {
case _RecordReturnRequest():
return $default(_that.dispatchId,_that.creditNoteDecision,_that.id,_that.lines,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String dispatchId,  String? creditNoteDecision,  String? id,  List<ReturnLineRequest>? lines,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _RecordReturnRequest() when $default != null:
return $default(_that.dispatchId,_that.creditNoteDecision,_that.id,_that.lines,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecordReturnRequest implements RecordReturnRequest {
  const _RecordReturnRequest({required this.dispatchId, this.creditNoteDecision, this.id, final  List<ReturnLineRequest>? lines, this.note}): _lines = lines;
  factory _RecordReturnRequest.fromJson(Map<String, dynamic> json) => _$RecordReturnRequestFromJson(json);

@override final  String dispatchId;
/// one of {@link CreditNoteDecision CreditNoteDecision}; <code>PENDING</code> when omitted
@override final  String? creditNoteDecision;
@override final  String? id;
 final  List<ReturnLineRequest>? _lines;
@override List<ReturnLineRequest>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;

/// Create a copy of RecordReturnRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordReturnRequestCopyWith<_RecordReturnRequest> get copyWith => __$RecordReturnRequestCopyWithImpl<_RecordReturnRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecordReturnRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordReturnRequest&&(identical(other.dispatchId, dispatchId) || other.dispatchId == dispatchId)&&(identical(other.creditNoteDecision, creditNoteDecision) || other.creditNoteDecision == creditNoteDecision)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dispatchId,creditNoteDecision,id,const DeepCollectionEquality().hash(_lines),note);

@override
String toString() {
  return 'RecordReturnRequest(dispatchId: $dispatchId, creditNoteDecision: $creditNoteDecision, id: $id, lines: $lines, note: $note)';
}


}

/// @nodoc
abstract mixin class _$RecordReturnRequestCopyWith<$Res> implements $RecordReturnRequestCopyWith<$Res> {
  factory _$RecordReturnRequestCopyWith(_RecordReturnRequest value, $Res Function(_RecordReturnRequest) _then) = __$RecordReturnRequestCopyWithImpl;
@override @useResult
$Res call({
 String dispatchId, String? creditNoteDecision, String? id, List<ReturnLineRequest>? lines, String? note
});




}
/// @nodoc
class __$RecordReturnRequestCopyWithImpl<$Res>
    implements _$RecordReturnRequestCopyWith<$Res> {
  __$RecordReturnRequestCopyWithImpl(this._self, this._then);

  final _RecordReturnRequest _self;
  final $Res Function(_RecordReturnRequest) _then;

/// Create a copy of RecordReturnRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dispatchId = null,Object? creditNoteDecision = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,}) {
  return _then(_RecordReturnRequest(
dispatchId: null == dispatchId ? _self.dispatchId : dispatchId // ignore: cast_nullable_to_non_nullable
as String,creditNoteDecision: freezed == creditNoteDecision ? _self.creditNoteDecision : creditNoteDecision // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<ReturnLineRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
