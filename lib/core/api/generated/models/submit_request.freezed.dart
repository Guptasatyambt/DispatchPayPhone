// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitRequest {

 String? get asrVersion;/// when the member spoke, ISO-8601 with offset; the server's time when omitted.
///                           or more than 10 minutes off.
 String? get capturedAt;/// the client's id for this submission; resubmitting it returns the same command
 String? get clientOperationId;/// e.g. <code>hi-IN</code>, <code>en-IN</code>
 String? get locale;/// the (edited) ASR text
 String? get transcript;
/// Create a copy of SubmitRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitRequestCopyWith<SubmitRequest> get copyWith => _$SubmitRequestCopyWithImpl<SubmitRequest>(this as SubmitRequest, _$identity);

  /// Serializes this SubmitRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitRequest&&(identical(other.asrVersion, asrVersion) || other.asrVersion == asrVersion)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.transcript, transcript) || other.transcript == transcript));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asrVersion,capturedAt,clientOperationId,locale,transcript);

@override
String toString() {
  return 'SubmitRequest(asrVersion: $asrVersion, capturedAt: $capturedAt, clientOperationId: $clientOperationId, locale: $locale, transcript: $transcript)';
}


}

/// @nodoc
abstract mixin class $SubmitRequestCopyWith<$Res>  {
  factory $SubmitRequestCopyWith(SubmitRequest value, $Res Function(SubmitRequest) _then) = _$SubmitRequestCopyWithImpl;
@useResult
$Res call({
 String? asrVersion, String? capturedAt, String? clientOperationId, String? locale, String? transcript
});




}
/// @nodoc
class _$SubmitRequestCopyWithImpl<$Res>
    implements $SubmitRequestCopyWith<$Res> {
  _$SubmitRequestCopyWithImpl(this._self, this._then);

  final SubmitRequest _self;
  final $Res Function(SubmitRequest) _then;

/// Create a copy of SubmitRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asrVersion = freezed,Object? capturedAt = freezed,Object? clientOperationId = freezed,Object? locale = freezed,Object? transcript = freezed,}) {
  return _then(_self.copyWith(
asrVersion: freezed == asrVersion ? _self.asrVersion : asrVersion // ignore: cast_nullable_to_non_nullable
as String?,capturedAt: freezed == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as String?,clientOperationId: freezed == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String?,locale: freezed == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String?,transcript: freezed == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubmitRequest].
extension SubmitRequestPatterns on SubmitRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubmitRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubmitRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubmitRequest value)  $default,){
final _that = this;
switch (_that) {
case _SubmitRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubmitRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SubmitRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? asrVersion,  String? capturedAt,  String? clientOperationId,  String? locale,  String? transcript)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubmitRequest() when $default != null:
return $default(_that.asrVersion,_that.capturedAt,_that.clientOperationId,_that.locale,_that.transcript);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? asrVersion,  String? capturedAt,  String? clientOperationId,  String? locale,  String? transcript)  $default,) {final _that = this;
switch (_that) {
case _SubmitRequest():
return $default(_that.asrVersion,_that.capturedAt,_that.clientOperationId,_that.locale,_that.transcript);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? asrVersion,  String? capturedAt,  String? clientOperationId,  String? locale,  String? transcript)?  $default,) {final _that = this;
switch (_that) {
case _SubmitRequest() when $default != null:
return $default(_that.asrVersion,_that.capturedAt,_that.clientOperationId,_that.locale,_that.transcript);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubmitRequest implements SubmitRequest {
  const _SubmitRequest({this.asrVersion, this.capturedAt, this.clientOperationId, this.locale, this.transcript});
  factory _SubmitRequest.fromJson(Map<String, dynamic> json) => _$SubmitRequestFromJson(json);

@override final  String? asrVersion;
/// when the member spoke, ISO-8601 with offset; the server's time when omitted.
///                           or more than 10 minutes off.
@override final  String? capturedAt;
/// the client's id for this submission; resubmitting it returns the same command
@override final  String? clientOperationId;
/// e.g. <code>hi-IN</code>, <code>en-IN</code>
@override final  String? locale;
/// the (edited) ASR text
@override final  String? transcript;

/// Create a copy of SubmitRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitRequestCopyWith<_SubmitRequest> get copyWith => __$SubmitRequestCopyWithImpl<_SubmitRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubmitRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitRequest&&(identical(other.asrVersion, asrVersion) || other.asrVersion == asrVersion)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.transcript, transcript) || other.transcript == transcript));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asrVersion,capturedAt,clientOperationId,locale,transcript);

@override
String toString() {
  return 'SubmitRequest(asrVersion: $asrVersion, capturedAt: $capturedAt, clientOperationId: $clientOperationId, locale: $locale, transcript: $transcript)';
}


}

/// @nodoc
abstract mixin class _$SubmitRequestCopyWith<$Res> implements $SubmitRequestCopyWith<$Res> {
  factory _$SubmitRequestCopyWith(_SubmitRequest value, $Res Function(_SubmitRequest) _then) = __$SubmitRequestCopyWithImpl;
@override @useResult
$Res call({
 String? asrVersion, String? capturedAt, String? clientOperationId, String? locale, String? transcript
});




}
/// @nodoc
class __$SubmitRequestCopyWithImpl<$Res>
    implements _$SubmitRequestCopyWith<$Res> {
  __$SubmitRequestCopyWithImpl(this._self, this._then);

  final _SubmitRequest _self;
  final $Res Function(_SubmitRequest) _then;

/// Create a copy of SubmitRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asrVersion = freezed,Object? capturedAt = freezed,Object? clientOperationId = freezed,Object? locale = freezed,Object? transcript = freezed,}) {
  return _then(_SubmitRequest(
asrVersion: freezed == asrVersion ? _self.asrVersion : asrVersion // ignore: cast_nullable_to_non_nullable
as String?,capturedAt: freezed == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as String?,clientOperationId: freezed == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String?,locale: freezed == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String?,transcript: freezed == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
