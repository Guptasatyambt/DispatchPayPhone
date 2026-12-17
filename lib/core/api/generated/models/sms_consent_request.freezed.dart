// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sms_consent_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SmsConsentRequest {

/// <code>OPTED_IN</code> or <code>OPTED_OUT</code>
 String? get consent; String? get note;/// how the customer agreed: <code>VERBAL</code>, <code>WRITTEN</code> or <code>APP</code>; required to opt in
 String? get source;
/// Create a copy of SmsConsentRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SmsConsentRequestCopyWith<SmsConsentRequest> get copyWith => _$SmsConsentRequestCopyWithImpl<SmsConsentRequest>(this as SmsConsentRequest, _$identity);

  /// Serializes this SmsConsentRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SmsConsentRequest&&(identical(other.consent, consent) || other.consent == consent)&&(identical(other.note, note) || other.note == note)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,consent,note,source);

@override
String toString() {
  return 'SmsConsentRequest(consent: $consent, note: $note, source: $source)';
}


}

/// @nodoc
abstract mixin class $SmsConsentRequestCopyWith<$Res>  {
  factory $SmsConsentRequestCopyWith(SmsConsentRequest value, $Res Function(SmsConsentRequest) _then) = _$SmsConsentRequestCopyWithImpl;
@useResult
$Res call({
 String? consent, String? note, String? source
});




}
/// @nodoc
class _$SmsConsentRequestCopyWithImpl<$Res>
    implements $SmsConsentRequestCopyWith<$Res> {
  _$SmsConsentRequestCopyWithImpl(this._self, this._then);

  final SmsConsentRequest _self;
  final $Res Function(SmsConsentRequest) _then;

/// Create a copy of SmsConsentRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? consent = freezed,Object? note = freezed,Object? source = freezed,}) {
  return _then(_self.copyWith(
consent: freezed == consent ? _self.consent : consent // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SmsConsentRequest].
extension SmsConsentRequestPatterns on SmsConsentRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SmsConsentRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SmsConsentRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SmsConsentRequest value)  $default,){
final _that = this;
switch (_that) {
case _SmsConsentRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SmsConsentRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SmsConsentRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? consent,  String? note,  String? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SmsConsentRequest() when $default != null:
return $default(_that.consent,_that.note,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? consent,  String? note,  String? source)  $default,) {final _that = this;
switch (_that) {
case _SmsConsentRequest():
return $default(_that.consent,_that.note,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? consent,  String? note,  String? source)?  $default,) {final _that = this;
switch (_that) {
case _SmsConsentRequest() when $default != null:
return $default(_that.consent,_that.note,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SmsConsentRequest implements SmsConsentRequest {
  const _SmsConsentRequest({this.consent, this.note, this.source});
  factory _SmsConsentRequest.fromJson(Map<String, dynamic> json) => _$SmsConsentRequestFromJson(json);

/// <code>OPTED_IN</code> or <code>OPTED_OUT</code>
@override final  String? consent;
@override final  String? note;
/// how the customer agreed: <code>VERBAL</code>, <code>WRITTEN</code> or <code>APP</code>; required to opt in
@override final  String? source;

/// Create a copy of SmsConsentRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SmsConsentRequestCopyWith<_SmsConsentRequest> get copyWith => __$SmsConsentRequestCopyWithImpl<_SmsConsentRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SmsConsentRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SmsConsentRequest&&(identical(other.consent, consent) || other.consent == consent)&&(identical(other.note, note) || other.note == note)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,consent,note,source);

@override
String toString() {
  return 'SmsConsentRequest(consent: $consent, note: $note, source: $source)';
}


}

/// @nodoc
abstract mixin class _$SmsConsentRequestCopyWith<$Res> implements $SmsConsentRequestCopyWith<$Res> {
  factory _$SmsConsentRequestCopyWith(_SmsConsentRequest value, $Res Function(_SmsConsentRequest) _then) = __$SmsConsentRequestCopyWithImpl;
@override @useResult
$Res call({
 String? consent, String? note, String? source
});




}
/// @nodoc
class __$SmsConsentRequestCopyWithImpl<$Res>
    implements _$SmsConsentRequestCopyWith<$Res> {
  __$SmsConsentRequestCopyWithImpl(this._self, this._then);

  final _SmsConsentRequest _self;
  final $Res Function(_SmsConsentRequest) _then;

/// Create a copy of SmsConsentRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? consent = freezed,Object? note = freezed,Object? source = freezed,}) {
  return _then(_SmsConsentRequest(
consent: freezed == consent ? _self.consent : consent // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
