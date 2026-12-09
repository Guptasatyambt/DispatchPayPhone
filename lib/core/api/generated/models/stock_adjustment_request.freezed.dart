// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_adjustment_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockAdjustmentRequest {

 String get godownId; List<StockLineRequest> get lines;/// one of {@link AdjustmentReason AdjustmentReason}; <code>OTHER</code> needs a note
 String get reason; String? get note;
/// Create a copy of StockAdjustmentRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockAdjustmentRequestCopyWith<StockAdjustmentRequest> get copyWith => _$StockAdjustmentRequestCopyWithImpl<StockAdjustmentRequest>(this as StockAdjustmentRequest, _$identity);

  /// Serializes this StockAdjustmentRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockAdjustmentRequest&&(identical(other.godownId, godownId) || other.godownId == godownId)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,godownId,const DeepCollectionEquality().hash(lines),reason,note);

@override
String toString() {
  return 'StockAdjustmentRequest(godownId: $godownId, lines: $lines, reason: $reason, note: $note)';
}


}

/// @nodoc
abstract mixin class $StockAdjustmentRequestCopyWith<$Res>  {
  factory $StockAdjustmentRequestCopyWith(StockAdjustmentRequest value, $Res Function(StockAdjustmentRequest) _then) = _$StockAdjustmentRequestCopyWithImpl;
@useResult
$Res call({
 String godownId, List<StockLineRequest> lines, String reason, String? note
});




}
/// @nodoc
class _$StockAdjustmentRequestCopyWithImpl<$Res>
    implements $StockAdjustmentRequestCopyWith<$Res> {
  _$StockAdjustmentRequestCopyWithImpl(this._self, this._then);

  final StockAdjustmentRequest _self;
  final $Res Function(StockAdjustmentRequest) _then;

/// Create a copy of StockAdjustmentRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? godownId = null,Object? lines = null,Object? reason = null,Object? note = freezed,}) {
  return _then(_self.copyWith(
godownId: null == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<StockLineRequest>,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockAdjustmentRequest].
extension StockAdjustmentRequestPatterns on StockAdjustmentRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockAdjustmentRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockAdjustmentRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockAdjustmentRequest value)  $default,){
final _that = this;
switch (_that) {
case _StockAdjustmentRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockAdjustmentRequest value)?  $default,){
final _that = this;
switch (_that) {
case _StockAdjustmentRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String godownId,  List<StockLineRequest> lines,  String reason,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockAdjustmentRequest() when $default != null:
return $default(_that.godownId,_that.lines,_that.reason,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String godownId,  List<StockLineRequest> lines,  String reason,  String? note)  $default,) {final _that = this;
switch (_that) {
case _StockAdjustmentRequest():
return $default(_that.godownId,_that.lines,_that.reason,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String godownId,  List<StockLineRequest> lines,  String reason,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _StockAdjustmentRequest() when $default != null:
return $default(_that.godownId,_that.lines,_that.reason,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StockAdjustmentRequest implements StockAdjustmentRequest {
  const _StockAdjustmentRequest({required this.godownId, required final  List<StockLineRequest> lines, required this.reason, this.note}): _lines = lines;
  factory _StockAdjustmentRequest.fromJson(Map<String, dynamic> json) => _$StockAdjustmentRequestFromJson(json);

@override final  String godownId;
 final  List<StockLineRequest> _lines;
@override List<StockLineRequest> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

/// one of {@link AdjustmentReason AdjustmentReason}; <code>OTHER</code> needs a note
@override final  String reason;
@override final  String? note;

/// Create a copy of StockAdjustmentRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockAdjustmentRequestCopyWith<_StockAdjustmentRequest> get copyWith => __$StockAdjustmentRequestCopyWithImpl<_StockAdjustmentRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StockAdjustmentRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockAdjustmentRequest&&(identical(other.godownId, godownId) || other.godownId == godownId)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,godownId,const DeepCollectionEquality().hash(_lines),reason,note);

@override
String toString() {
  return 'StockAdjustmentRequest(godownId: $godownId, lines: $lines, reason: $reason, note: $note)';
}


}

/// @nodoc
abstract mixin class _$StockAdjustmentRequestCopyWith<$Res> implements $StockAdjustmentRequestCopyWith<$Res> {
  factory _$StockAdjustmentRequestCopyWith(_StockAdjustmentRequest value, $Res Function(_StockAdjustmentRequest) _then) = __$StockAdjustmentRequestCopyWithImpl;
@override @useResult
$Res call({
 String godownId, List<StockLineRequest> lines, String reason, String? note
});




}
/// @nodoc
class __$StockAdjustmentRequestCopyWithImpl<$Res>
    implements _$StockAdjustmentRequestCopyWith<$Res> {
  __$StockAdjustmentRequestCopyWithImpl(this._self, this._then);

  final _StockAdjustmentRequest _self;
  final $Res Function(_StockAdjustmentRequest) _then;

/// Create a copy of StockAdjustmentRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? godownId = null,Object? lines = null,Object? reason = null,Object? note = freezed,}) {
  return _then(_StockAdjustmentRequest(
godownId: null == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<StockLineRequest>,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
