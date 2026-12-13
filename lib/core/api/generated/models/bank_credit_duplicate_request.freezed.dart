// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_credit_duplicate_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BankCreditDuplicateRequest {

 String? get duplicateOfId; String? get note;
/// Create a copy of BankCreditDuplicateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankCreditDuplicateRequestCopyWith<BankCreditDuplicateRequest> get copyWith => _$BankCreditDuplicateRequestCopyWithImpl<BankCreditDuplicateRequest>(this as BankCreditDuplicateRequest, _$identity);

  /// Serializes this BankCreditDuplicateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankCreditDuplicateRequest&&(identical(other.duplicateOfId, duplicateOfId) || other.duplicateOfId == duplicateOfId)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,duplicateOfId,note);

@override
String toString() {
  return 'BankCreditDuplicateRequest(duplicateOfId: $duplicateOfId, note: $note)';
}


}

/// @nodoc
abstract mixin class $BankCreditDuplicateRequestCopyWith<$Res>  {
  factory $BankCreditDuplicateRequestCopyWith(BankCreditDuplicateRequest value, $Res Function(BankCreditDuplicateRequest) _then) = _$BankCreditDuplicateRequestCopyWithImpl;
@useResult
$Res call({
 String? duplicateOfId, String? note
});




}
/// @nodoc
class _$BankCreditDuplicateRequestCopyWithImpl<$Res>
    implements $BankCreditDuplicateRequestCopyWith<$Res> {
  _$BankCreditDuplicateRequestCopyWithImpl(this._self, this._then);

  final BankCreditDuplicateRequest _self;
  final $Res Function(BankCreditDuplicateRequest) _then;

/// Create a copy of BankCreditDuplicateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? duplicateOfId = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
duplicateOfId: freezed == duplicateOfId ? _self.duplicateOfId : duplicateOfId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankCreditDuplicateRequest].
extension BankCreditDuplicateRequestPatterns on BankCreditDuplicateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankCreditDuplicateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankCreditDuplicateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankCreditDuplicateRequest value)  $default,){
final _that = this;
switch (_that) {
case _BankCreditDuplicateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankCreditDuplicateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BankCreditDuplicateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? duplicateOfId,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankCreditDuplicateRequest() when $default != null:
return $default(_that.duplicateOfId,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? duplicateOfId,  String? note)  $default,) {final _that = this;
switch (_that) {
case _BankCreditDuplicateRequest():
return $default(_that.duplicateOfId,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? duplicateOfId,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _BankCreditDuplicateRequest() when $default != null:
return $default(_that.duplicateOfId,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BankCreditDuplicateRequest implements BankCreditDuplicateRequest {
  const _BankCreditDuplicateRequest({this.duplicateOfId, this.note});
  factory _BankCreditDuplicateRequest.fromJson(Map<String, dynamic> json) => _$BankCreditDuplicateRequestFromJson(json);

@override final  String? duplicateOfId;
@override final  String? note;

/// Create a copy of BankCreditDuplicateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankCreditDuplicateRequestCopyWith<_BankCreditDuplicateRequest> get copyWith => __$BankCreditDuplicateRequestCopyWithImpl<_BankCreditDuplicateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankCreditDuplicateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankCreditDuplicateRequest&&(identical(other.duplicateOfId, duplicateOfId) || other.duplicateOfId == duplicateOfId)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,duplicateOfId,note);

@override
String toString() {
  return 'BankCreditDuplicateRequest(duplicateOfId: $duplicateOfId, note: $note)';
}


}

/// @nodoc
abstract mixin class _$BankCreditDuplicateRequestCopyWith<$Res> implements $BankCreditDuplicateRequestCopyWith<$Res> {
  factory _$BankCreditDuplicateRequestCopyWith(_BankCreditDuplicateRequest value, $Res Function(_BankCreditDuplicateRequest) _then) = __$BankCreditDuplicateRequestCopyWithImpl;
@override @useResult
$Res call({
 String? duplicateOfId, String? note
});




}
/// @nodoc
class __$BankCreditDuplicateRequestCopyWithImpl<$Res>
    implements _$BankCreditDuplicateRequestCopyWith<$Res> {
  __$BankCreditDuplicateRequestCopyWithImpl(this._self, this._then);

  final _BankCreditDuplicateRequest _self;
  final $Res Function(_BankCreditDuplicateRequest) _then;

/// Create a copy of BankCreditDuplicateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? duplicateOfId = freezed,Object? note = freezed,}) {
  return _then(_BankCreditDuplicateRequest(
duplicateOfId: freezed == duplicateOfId ? _self.duplicateOfId : duplicateOfId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
