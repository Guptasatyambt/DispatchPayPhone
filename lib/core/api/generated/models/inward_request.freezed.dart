// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inward_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InwardRequest {

 String get godownId; List<StockLineRequest> get lines; String? get note;/// e.g. the supplier's bill number
 String? get reference;/// <code>INWARD</code> (default) or <code>OPENING</code>: the first stock of a product in the.
///                   godown, refused once the pair has any movement.
 String? get source;
/// Create a copy of InwardRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InwardRequestCopyWith<InwardRequest> get copyWith => _$InwardRequestCopyWithImpl<InwardRequest>(this as InwardRequest, _$identity);

  /// Serializes this InwardRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InwardRequest&&(identical(other.godownId, godownId) || other.godownId == godownId)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,godownId,const DeepCollectionEquality().hash(lines),note,reference,source);

@override
String toString() {
  return 'InwardRequest(godownId: $godownId, lines: $lines, note: $note, reference: $reference, source: $source)';
}


}

/// @nodoc
abstract mixin class $InwardRequestCopyWith<$Res>  {
  factory $InwardRequestCopyWith(InwardRequest value, $Res Function(InwardRequest) _then) = _$InwardRequestCopyWithImpl;
@useResult
$Res call({
 String godownId, List<StockLineRequest> lines, String? note, String? reference, String? source
});




}
/// @nodoc
class _$InwardRequestCopyWithImpl<$Res>
    implements $InwardRequestCopyWith<$Res> {
  _$InwardRequestCopyWithImpl(this._self, this._then);

  final InwardRequest _self;
  final $Res Function(InwardRequest) _then;

/// Create a copy of InwardRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? godownId = null,Object? lines = null,Object? note = freezed,Object? reference = freezed,Object? source = freezed,}) {
  return _then(_self.copyWith(
godownId: null == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<StockLineRequest>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InwardRequest].
extension InwardRequestPatterns on InwardRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InwardRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InwardRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InwardRequest value)  $default,){
final _that = this;
switch (_that) {
case _InwardRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InwardRequest value)?  $default,){
final _that = this;
switch (_that) {
case _InwardRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String godownId,  List<StockLineRequest> lines,  String? note,  String? reference,  String? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InwardRequest() when $default != null:
return $default(_that.godownId,_that.lines,_that.note,_that.reference,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String godownId,  List<StockLineRequest> lines,  String? note,  String? reference,  String? source)  $default,) {final _that = this;
switch (_that) {
case _InwardRequest():
return $default(_that.godownId,_that.lines,_that.note,_that.reference,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String godownId,  List<StockLineRequest> lines,  String? note,  String? reference,  String? source)?  $default,) {final _that = this;
switch (_that) {
case _InwardRequest() when $default != null:
return $default(_that.godownId,_that.lines,_that.note,_that.reference,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InwardRequest implements InwardRequest {
  const _InwardRequest({required this.godownId, required final  List<StockLineRequest> lines, this.note, this.reference, this.source}): _lines = lines;
  factory _InwardRequest.fromJson(Map<String, dynamic> json) => _$InwardRequestFromJson(json);

@override final  String godownId;
 final  List<StockLineRequest> _lines;
@override List<StockLineRequest> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override final  String? note;
/// e.g. the supplier's bill number
@override final  String? reference;
/// <code>INWARD</code> (default) or <code>OPENING</code>: the first stock of a product in the.
///                   godown, refused once the pair has any movement.
@override final  String? source;

/// Create a copy of InwardRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InwardRequestCopyWith<_InwardRequest> get copyWith => __$InwardRequestCopyWithImpl<_InwardRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InwardRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InwardRequest&&(identical(other.godownId, godownId) || other.godownId == godownId)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,godownId,const DeepCollectionEquality().hash(_lines),note,reference,source);

@override
String toString() {
  return 'InwardRequest(godownId: $godownId, lines: $lines, note: $note, reference: $reference, source: $source)';
}


}

/// @nodoc
abstract mixin class _$InwardRequestCopyWith<$Res> implements $InwardRequestCopyWith<$Res> {
  factory _$InwardRequestCopyWith(_InwardRequest value, $Res Function(_InwardRequest) _then) = __$InwardRequestCopyWithImpl;
@override @useResult
$Res call({
 String godownId, List<StockLineRequest> lines, String? note, String? reference, String? source
});




}
/// @nodoc
class __$InwardRequestCopyWithImpl<$Res>
    implements _$InwardRequestCopyWith<$Res> {
  __$InwardRequestCopyWithImpl(this._self, this._then);

  final _InwardRequest _self;
  final $Res Function(_InwardRequest) _then;

/// Create a copy of InwardRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? godownId = null,Object? lines = null,Object? note = freezed,Object? reference = freezed,Object? source = freezed,}) {
  return _then(_InwardRequest(
godownId: null == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<StockLineRequest>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
