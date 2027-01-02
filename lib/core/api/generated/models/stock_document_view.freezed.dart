// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_document_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockDocumentView {

 String? get createdByMembershipId; String? get godownId; String? get id; List<DocumentLineView>? get lines; String? get note; DateTime? get postedAt; StockDocumentViewReason? get reason; String? get reference; StockDocumentViewType? get type;/// e.g. a batch bought above the selling price; shown only to cost readers
 List<StockWarning>? get warnings;
/// Create a copy of StockDocumentView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockDocumentViewCopyWith<StockDocumentView> get copyWith => _$StockDocumentViewCopyWithImpl<StockDocumentView>(this as StockDocumentView, _$identity);

  /// Serializes this StockDocumentView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockDocumentView&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.warnings, warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdByMembershipId,godownId,id,const DeepCollectionEquality().hash(lines),note,postedAt,reason,reference,type,const DeepCollectionEquality().hash(warnings));

@override
String toString() {
  return 'StockDocumentView(createdByMembershipId: $createdByMembershipId, godownId: $godownId, id: $id, lines: $lines, note: $note, postedAt: $postedAt, reason: $reason, reference: $reference, type: $type, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class $StockDocumentViewCopyWith<$Res>  {
  factory $StockDocumentViewCopyWith(StockDocumentView value, $Res Function(StockDocumentView) _then) = _$StockDocumentViewCopyWithImpl;
@useResult
$Res call({
 String? createdByMembershipId, String? godownId, String? id, List<DocumentLineView>? lines, String? note, DateTime? postedAt, StockDocumentViewReason? reason, String? reference, StockDocumentViewType? type, List<StockWarning>? warnings
});




}
/// @nodoc
class _$StockDocumentViewCopyWithImpl<$Res>
    implements $StockDocumentViewCopyWith<$Res> {
  _$StockDocumentViewCopyWithImpl(this._self, this._then);

  final StockDocumentView _self;
  final $Res Function(StockDocumentView) _then;

/// Create a copy of StockDocumentView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createdByMembershipId = freezed,Object? godownId = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? postedAt = freezed,Object? reason = freezed,Object? reference = freezed,Object? type = freezed,Object? warnings = freezed,}) {
  return _then(_self.copyWith(
createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<DocumentLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,postedAt: freezed == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as StockDocumentViewReason?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as StockDocumentViewType?,warnings: freezed == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<StockWarning>?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockDocumentView].
extension StockDocumentViewPatterns on StockDocumentView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockDocumentView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockDocumentView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockDocumentView value)  $default,){
final _that = this;
switch (_that) {
case _StockDocumentView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockDocumentView value)?  $default,){
final _that = this;
switch (_that) {
case _StockDocumentView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? createdByMembershipId,  String? godownId,  String? id,  List<DocumentLineView>? lines,  String? note,  DateTime? postedAt,  StockDocumentViewReason? reason,  String? reference,  StockDocumentViewType? type,  List<StockWarning>? warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockDocumentView() when $default != null:
return $default(_that.createdByMembershipId,_that.godownId,_that.id,_that.lines,_that.note,_that.postedAt,_that.reason,_that.reference,_that.type,_that.warnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? createdByMembershipId,  String? godownId,  String? id,  List<DocumentLineView>? lines,  String? note,  DateTime? postedAt,  StockDocumentViewReason? reason,  String? reference,  StockDocumentViewType? type,  List<StockWarning>? warnings)  $default,) {final _that = this;
switch (_that) {
case _StockDocumentView():
return $default(_that.createdByMembershipId,_that.godownId,_that.id,_that.lines,_that.note,_that.postedAt,_that.reason,_that.reference,_that.type,_that.warnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? createdByMembershipId,  String? godownId,  String? id,  List<DocumentLineView>? lines,  String? note,  DateTime? postedAt,  StockDocumentViewReason? reason,  String? reference,  StockDocumentViewType? type,  List<StockWarning>? warnings)?  $default,) {final _that = this;
switch (_that) {
case _StockDocumentView() when $default != null:
return $default(_that.createdByMembershipId,_that.godownId,_that.id,_that.lines,_that.note,_that.postedAt,_that.reason,_that.reference,_that.type,_that.warnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StockDocumentView implements StockDocumentView {
  const _StockDocumentView({this.createdByMembershipId, this.godownId, this.id, final  List<DocumentLineView>? lines, this.note, this.postedAt, this.reason, this.reference, this.type, final  List<StockWarning>? warnings}): _lines = lines,_warnings = warnings;
  factory _StockDocumentView.fromJson(Map<String, dynamic> json) => _$StockDocumentViewFromJson(json);

@override final  String? createdByMembershipId;
@override final  String? godownId;
@override final  String? id;
 final  List<DocumentLineView>? _lines;
@override List<DocumentLineView>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
@override final  DateTime? postedAt;
@override final  StockDocumentViewReason? reason;
@override final  String? reference;
@override final  StockDocumentViewType? type;
/// e.g. a batch bought above the selling price; shown only to cost readers
 final  List<StockWarning>? _warnings;
/// e.g. a batch bought above the selling price; shown only to cost readers
@override List<StockWarning>? get warnings {
  final value = _warnings;
  if (value == null) return null;
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of StockDocumentView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockDocumentViewCopyWith<_StockDocumentView> get copyWith => __$StockDocumentViewCopyWithImpl<_StockDocumentView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StockDocumentViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockDocumentView&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._warnings, _warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdByMembershipId,godownId,id,const DeepCollectionEquality().hash(_lines),note,postedAt,reason,reference,type,const DeepCollectionEquality().hash(_warnings));

@override
String toString() {
  return 'StockDocumentView(createdByMembershipId: $createdByMembershipId, godownId: $godownId, id: $id, lines: $lines, note: $note, postedAt: $postedAt, reason: $reason, reference: $reference, type: $type, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class _$StockDocumentViewCopyWith<$Res> implements $StockDocumentViewCopyWith<$Res> {
  factory _$StockDocumentViewCopyWith(_StockDocumentView value, $Res Function(_StockDocumentView) _then) = __$StockDocumentViewCopyWithImpl;
@override @useResult
$Res call({
 String? createdByMembershipId, String? godownId, String? id, List<DocumentLineView>? lines, String? note, DateTime? postedAt, StockDocumentViewReason? reason, String? reference, StockDocumentViewType? type, List<StockWarning>? warnings
});




}
/// @nodoc
class __$StockDocumentViewCopyWithImpl<$Res>
    implements _$StockDocumentViewCopyWith<$Res> {
  __$StockDocumentViewCopyWithImpl(this._self, this._then);

  final _StockDocumentView _self;
  final $Res Function(_StockDocumentView) _then;

/// Create a copy of StockDocumentView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createdByMembershipId = freezed,Object? godownId = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? postedAt = freezed,Object? reason = freezed,Object? reference = freezed,Object? type = freezed,Object? warnings = freezed,}) {
  return _then(_StockDocumentView(
createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<DocumentLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,postedAt: freezed == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as StockDocumentViewReason?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as StockDocumentViewType?,warnings: freezed == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<StockWarning>?,
  ));
}


}

// dart format on
