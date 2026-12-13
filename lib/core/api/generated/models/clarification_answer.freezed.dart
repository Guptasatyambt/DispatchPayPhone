// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clarification_answer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClarificationAnswer {

/// for a <code>PICK</code> item; <code>value</code> for a <code>VALUE</code> item
 String? get candidateId; String? get field; String? get value;
/// Create a copy of ClarificationAnswer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClarificationAnswerCopyWith<ClarificationAnswer> get copyWith => _$ClarificationAnswerCopyWithImpl<ClarificationAnswer>(this as ClarificationAnswer, _$identity);

  /// Serializes this ClarificationAnswer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClarificationAnswer&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId)&&(identical(other.field, field) || other.field == field)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,candidateId,field,value);

@override
String toString() {
  return 'ClarificationAnswer(candidateId: $candidateId, field: $field, value: $value)';
}


}

/// @nodoc
abstract mixin class $ClarificationAnswerCopyWith<$Res>  {
  factory $ClarificationAnswerCopyWith(ClarificationAnswer value, $Res Function(ClarificationAnswer) _then) = _$ClarificationAnswerCopyWithImpl;
@useResult
$Res call({
 String? candidateId, String? field, String? value
});




}
/// @nodoc
class _$ClarificationAnswerCopyWithImpl<$Res>
    implements $ClarificationAnswerCopyWith<$Res> {
  _$ClarificationAnswerCopyWithImpl(this._self, this._then);

  final ClarificationAnswer _self;
  final $Res Function(ClarificationAnswer) _then;

/// Create a copy of ClarificationAnswer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? candidateId = freezed,Object? field = freezed,Object? value = freezed,}) {
  return _then(_self.copyWith(
candidateId: freezed == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as String?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClarificationAnswer].
extension ClarificationAnswerPatterns on ClarificationAnswer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClarificationAnswer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClarificationAnswer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClarificationAnswer value)  $default,){
final _that = this;
switch (_that) {
case _ClarificationAnswer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClarificationAnswer value)?  $default,){
final _that = this;
switch (_that) {
case _ClarificationAnswer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? candidateId,  String? field,  String? value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClarificationAnswer() when $default != null:
return $default(_that.candidateId,_that.field,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? candidateId,  String? field,  String? value)  $default,) {final _that = this;
switch (_that) {
case _ClarificationAnswer():
return $default(_that.candidateId,_that.field,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? candidateId,  String? field,  String? value)?  $default,) {final _that = this;
switch (_that) {
case _ClarificationAnswer() when $default != null:
return $default(_that.candidateId,_that.field,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClarificationAnswer implements ClarificationAnswer {
  const _ClarificationAnswer({this.candidateId, this.field, this.value});
  factory _ClarificationAnswer.fromJson(Map<String, dynamic> json) => _$ClarificationAnswerFromJson(json);

/// for a <code>PICK</code> item; <code>value</code> for a <code>VALUE</code> item
@override final  String? candidateId;
@override final  String? field;
@override final  String? value;

/// Create a copy of ClarificationAnswer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClarificationAnswerCopyWith<_ClarificationAnswer> get copyWith => __$ClarificationAnswerCopyWithImpl<_ClarificationAnswer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClarificationAnswerToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClarificationAnswer&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId)&&(identical(other.field, field) || other.field == field)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,candidateId,field,value);

@override
String toString() {
  return 'ClarificationAnswer(candidateId: $candidateId, field: $field, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ClarificationAnswerCopyWith<$Res> implements $ClarificationAnswerCopyWith<$Res> {
  factory _$ClarificationAnswerCopyWith(_ClarificationAnswer value, $Res Function(_ClarificationAnswer) _then) = __$ClarificationAnswerCopyWithImpl;
@override @useResult
$Res call({
 String? candidateId, String? field, String? value
});




}
/// @nodoc
class __$ClarificationAnswerCopyWithImpl<$Res>
    implements _$ClarificationAnswerCopyWith<$Res> {
  __$ClarificationAnswerCopyWithImpl(this._self, this._then);

  final _ClarificationAnswer _self;
  final $Res Function(_ClarificationAnswer) _then;

/// Create a copy of ClarificationAnswer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? candidateId = freezed,Object? field = freezed,Object? value = freezed,}) {
  return _then(_ClarificationAnswer(
candidateId: freezed == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as String?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
