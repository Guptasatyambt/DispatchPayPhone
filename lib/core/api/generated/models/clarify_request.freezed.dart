// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clarify_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClarifyRequest {

 List<ClarificationAnswer>? get answers;/// the revision the answers are for: the current one
 int? get revision;
/// Create a copy of ClarifyRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClarifyRequestCopyWith<ClarifyRequest> get copyWith => _$ClarifyRequestCopyWithImpl<ClarifyRequest>(this as ClarifyRequest, _$identity);

  /// Serializes this ClarifyRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClarifyRequest&&const DeepCollectionEquality().equals(other.answers, answers)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(answers),revision);

@override
String toString() {
  return 'ClarifyRequest(answers: $answers, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $ClarifyRequestCopyWith<$Res>  {
  factory $ClarifyRequestCopyWith(ClarifyRequest value, $Res Function(ClarifyRequest) _then) = _$ClarifyRequestCopyWithImpl;
@useResult
$Res call({
 List<ClarificationAnswer>? answers, int? revision
});




}
/// @nodoc
class _$ClarifyRequestCopyWithImpl<$Res>
    implements $ClarifyRequestCopyWith<$Res> {
  _$ClarifyRequestCopyWithImpl(this._self, this._then);

  final ClarifyRequest _self;
  final $Res Function(ClarifyRequest) _then;

/// Create a copy of ClarifyRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? answers = freezed,Object? revision = freezed,}) {
  return _then(_self.copyWith(
answers: freezed == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<ClarificationAnswer>?,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClarifyRequest].
extension ClarifyRequestPatterns on ClarifyRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClarifyRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClarifyRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClarifyRequest value)  $default,){
final _that = this;
switch (_that) {
case _ClarifyRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClarifyRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ClarifyRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ClarificationAnswer>? answers,  int? revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClarifyRequest() when $default != null:
return $default(_that.answers,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ClarificationAnswer>? answers,  int? revision)  $default,) {final _that = this;
switch (_that) {
case _ClarifyRequest():
return $default(_that.answers,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ClarificationAnswer>? answers,  int? revision)?  $default,) {final _that = this;
switch (_that) {
case _ClarifyRequest() when $default != null:
return $default(_that.answers,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClarifyRequest implements ClarifyRequest {
  const _ClarifyRequest({final  List<ClarificationAnswer>? answers, this.revision}): _answers = answers;
  factory _ClarifyRequest.fromJson(Map<String, dynamic> json) => _$ClarifyRequestFromJson(json);

 final  List<ClarificationAnswer>? _answers;
@override List<ClarificationAnswer>? get answers {
  final value = _answers;
  if (value == null) return null;
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// the revision the answers are for: the current one
@override final  int? revision;

/// Create a copy of ClarifyRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClarifyRequestCopyWith<_ClarifyRequest> get copyWith => __$ClarifyRequestCopyWithImpl<_ClarifyRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClarifyRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClarifyRequest&&const DeepCollectionEquality().equals(other._answers, _answers)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_answers),revision);

@override
String toString() {
  return 'ClarifyRequest(answers: $answers, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$ClarifyRequestCopyWith<$Res> implements $ClarifyRequestCopyWith<$Res> {
  factory _$ClarifyRequestCopyWith(_ClarifyRequest value, $Res Function(_ClarifyRequest) _then) = __$ClarifyRequestCopyWithImpl;
@override @useResult
$Res call({
 List<ClarificationAnswer>? answers, int? revision
});




}
/// @nodoc
class __$ClarifyRequestCopyWithImpl<$Res>
    implements _$ClarifyRequestCopyWith<$Res> {
  __$ClarifyRequestCopyWithImpl(this._self, this._then);

  final _ClarifyRequest _self;
  final $Res Function(_ClarifyRequest) _then;

/// Create a copy of ClarifyRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? answers = freezed,Object? revision = freezed,}) {
  return _then(_ClarifyRequest(
answers: freezed == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<ClarificationAnswer>?,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
