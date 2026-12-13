// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voice_command_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VoiceCommandView {

/// the live answer of an <code>ANSWERED</code> query
 dynamic get answer;/// why the answer could not be read (e.g. <code>ACCESS_DENIED</code>)
 String? get answerError; String? get asrVersion; DateTime? get capturedAt; String? get clientOperationId; DateTime? get createdAt; List<String>? get detectedIntents;/// until when it may still be extracted, clarified or confirmed
 DateTime? get expiresAt; String? get failureCode; String? get failureMessage; String? get id; String? get intent; String? get locale; ProposalView? get proposal;/// what an <code>EXECUTED</code> command created
 ResultView? get result; VoiceCommandViewStatus? get status;/// <code>null</code> once purged by retention
 String? get transcript; String? get unsupportedReason; DateTime? get updatedAt;
/// Create a copy of VoiceCommandView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceCommandViewCopyWith<VoiceCommandView> get copyWith => _$VoiceCommandViewCopyWithImpl<VoiceCommandView>(this as VoiceCommandView, _$identity);

  /// Serializes this VoiceCommandView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceCommandView&&const DeepCollectionEquality().equals(other.answer, answer)&&(identical(other.answerError, answerError) || other.answerError == answerError)&&(identical(other.asrVersion, asrVersion) || other.asrVersion == asrVersion)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.detectedIntents, detectedIntents)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.failureCode, failureCode) || other.failureCode == failureCode)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.id, id) || other.id == id)&&(identical(other.intent, intent) || other.intent == intent)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.proposal, proposal) || other.proposal == proposal)&&(identical(other.result, result) || other.result == result)&&(identical(other.status, status) || other.status == status)&&(identical(other.transcript, transcript) || other.transcript == transcript)&&(identical(other.unsupportedReason, unsupportedReason) || other.unsupportedReason == unsupportedReason)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(answer),answerError,asrVersion,capturedAt,clientOperationId,createdAt,const DeepCollectionEquality().hash(detectedIntents),expiresAt,failureCode,failureMessage,id,intent,locale,proposal,result,status,transcript,unsupportedReason,updatedAt]);

@override
String toString() {
  return 'VoiceCommandView(answer: $answer, answerError: $answerError, asrVersion: $asrVersion, capturedAt: $capturedAt, clientOperationId: $clientOperationId, createdAt: $createdAt, detectedIntents: $detectedIntents, expiresAt: $expiresAt, failureCode: $failureCode, failureMessage: $failureMessage, id: $id, intent: $intent, locale: $locale, proposal: $proposal, result: $result, status: $status, transcript: $transcript, unsupportedReason: $unsupportedReason, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $VoiceCommandViewCopyWith<$Res>  {
  factory $VoiceCommandViewCopyWith(VoiceCommandView value, $Res Function(VoiceCommandView) _then) = _$VoiceCommandViewCopyWithImpl;
@useResult
$Res call({
 dynamic answer, String? answerError, String? asrVersion, DateTime? capturedAt, String? clientOperationId, DateTime? createdAt, List<String>? detectedIntents, DateTime? expiresAt, String? failureCode, String? failureMessage, String? id, String? intent, String? locale, ProposalView? proposal, ResultView? result, VoiceCommandViewStatus? status, String? transcript, String? unsupportedReason, DateTime? updatedAt
});


$ProposalViewCopyWith<$Res>? get proposal;$ResultViewCopyWith<$Res>? get result;

}
/// @nodoc
class _$VoiceCommandViewCopyWithImpl<$Res>
    implements $VoiceCommandViewCopyWith<$Res> {
  _$VoiceCommandViewCopyWithImpl(this._self, this._then);

  final VoiceCommandView _self;
  final $Res Function(VoiceCommandView) _then;

/// Create a copy of VoiceCommandView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? answer = freezed,Object? answerError = freezed,Object? asrVersion = freezed,Object? capturedAt = freezed,Object? clientOperationId = freezed,Object? createdAt = freezed,Object? detectedIntents = freezed,Object? expiresAt = freezed,Object? failureCode = freezed,Object? failureMessage = freezed,Object? id = freezed,Object? intent = freezed,Object? locale = freezed,Object? proposal = freezed,Object? result = freezed,Object? status = freezed,Object? transcript = freezed,Object? unsupportedReason = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as dynamic,answerError: freezed == answerError ? _self.answerError : answerError // ignore: cast_nullable_to_non_nullable
as String?,asrVersion: freezed == asrVersion ? _self.asrVersion : asrVersion // ignore: cast_nullable_to_non_nullable
as String?,capturedAt: freezed == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,clientOperationId: freezed == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,detectedIntents: freezed == detectedIntents ? _self.detectedIntents : detectedIntents // ignore: cast_nullable_to_non_nullable
as List<String>?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,failureCode: freezed == failureCode ? _self.failureCode : failureCode // ignore: cast_nullable_to_non_nullable
as String?,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,intent: freezed == intent ? _self.intent : intent // ignore: cast_nullable_to_non_nullable
as String?,locale: freezed == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String?,proposal: freezed == proposal ? _self.proposal : proposal // ignore: cast_nullable_to_non_nullable
as ProposalView?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ResultView?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VoiceCommandViewStatus?,transcript: freezed == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String?,unsupportedReason: freezed == unsupportedReason ? _self.unsupportedReason : unsupportedReason // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of VoiceCommandView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProposalViewCopyWith<$Res>? get proposal {
    if (_self.proposal == null) {
    return null;
  }

  return $ProposalViewCopyWith<$Res>(_self.proposal!, (value) {
    return _then(_self.copyWith(proposal: value));
  });
}/// Create a copy of VoiceCommandView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResultViewCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $ResultViewCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [VoiceCommandView].
extension VoiceCommandViewPatterns on VoiceCommandView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceCommandView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceCommandView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceCommandView value)  $default,){
final _that = this;
switch (_that) {
case _VoiceCommandView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceCommandView value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceCommandView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( dynamic answer,  String? answerError,  String? asrVersion,  DateTime? capturedAt,  String? clientOperationId,  DateTime? createdAt,  List<String>? detectedIntents,  DateTime? expiresAt,  String? failureCode,  String? failureMessage,  String? id,  String? intent,  String? locale,  ProposalView? proposal,  ResultView? result,  VoiceCommandViewStatus? status,  String? transcript,  String? unsupportedReason,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceCommandView() when $default != null:
return $default(_that.answer,_that.answerError,_that.asrVersion,_that.capturedAt,_that.clientOperationId,_that.createdAt,_that.detectedIntents,_that.expiresAt,_that.failureCode,_that.failureMessage,_that.id,_that.intent,_that.locale,_that.proposal,_that.result,_that.status,_that.transcript,_that.unsupportedReason,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( dynamic answer,  String? answerError,  String? asrVersion,  DateTime? capturedAt,  String? clientOperationId,  DateTime? createdAt,  List<String>? detectedIntents,  DateTime? expiresAt,  String? failureCode,  String? failureMessage,  String? id,  String? intent,  String? locale,  ProposalView? proposal,  ResultView? result,  VoiceCommandViewStatus? status,  String? transcript,  String? unsupportedReason,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _VoiceCommandView():
return $default(_that.answer,_that.answerError,_that.asrVersion,_that.capturedAt,_that.clientOperationId,_that.createdAt,_that.detectedIntents,_that.expiresAt,_that.failureCode,_that.failureMessage,_that.id,_that.intent,_that.locale,_that.proposal,_that.result,_that.status,_that.transcript,_that.unsupportedReason,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( dynamic answer,  String? answerError,  String? asrVersion,  DateTime? capturedAt,  String? clientOperationId,  DateTime? createdAt,  List<String>? detectedIntents,  DateTime? expiresAt,  String? failureCode,  String? failureMessage,  String? id,  String? intent,  String? locale,  ProposalView? proposal,  ResultView? result,  VoiceCommandViewStatus? status,  String? transcript,  String? unsupportedReason,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _VoiceCommandView() when $default != null:
return $default(_that.answer,_that.answerError,_that.asrVersion,_that.capturedAt,_that.clientOperationId,_that.createdAt,_that.detectedIntents,_that.expiresAt,_that.failureCode,_that.failureMessage,_that.id,_that.intent,_that.locale,_that.proposal,_that.result,_that.status,_that.transcript,_that.unsupportedReason,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VoiceCommandView implements VoiceCommandView {
  const _VoiceCommandView({this.answer, this.answerError, this.asrVersion, this.capturedAt, this.clientOperationId, this.createdAt, final  List<String>? detectedIntents, this.expiresAt, this.failureCode, this.failureMessage, this.id, this.intent, this.locale, this.proposal, this.result, this.status, this.transcript, this.unsupportedReason, this.updatedAt}): _detectedIntents = detectedIntents;
  factory _VoiceCommandView.fromJson(Map<String, dynamic> json) => _$VoiceCommandViewFromJson(json);

/// the live answer of an <code>ANSWERED</code> query
@override final  dynamic answer;
/// why the answer could not be read (e.g. <code>ACCESS_DENIED</code>)
@override final  String? answerError;
@override final  String? asrVersion;
@override final  DateTime? capturedAt;
@override final  String? clientOperationId;
@override final  DateTime? createdAt;
 final  List<String>? _detectedIntents;
@override List<String>? get detectedIntents {
  final value = _detectedIntents;
  if (value == null) return null;
  if (_detectedIntents is EqualUnmodifiableListView) return _detectedIntents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// until when it may still be extracted, clarified or confirmed
@override final  DateTime? expiresAt;
@override final  String? failureCode;
@override final  String? failureMessage;
@override final  String? id;
@override final  String? intent;
@override final  String? locale;
@override final  ProposalView? proposal;
/// what an <code>EXECUTED</code> command created
@override final  ResultView? result;
@override final  VoiceCommandViewStatus? status;
/// <code>null</code> once purged by retention
@override final  String? transcript;
@override final  String? unsupportedReason;
@override final  DateTime? updatedAt;

/// Create a copy of VoiceCommandView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceCommandViewCopyWith<_VoiceCommandView> get copyWith => __$VoiceCommandViewCopyWithImpl<_VoiceCommandView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VoiceCommandViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceCommandView&&const DeepCollectionEquality().equals(other.answer, answer)&&(identical(other.answerError, answerError) || other.answerError == answerError)&&(identical(other.asrVersion, asrVersion) || other.asrVersion == asrVersion)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._detectedIntents, _detectedIntents)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.failureCode, failureCode) || other.failureCode == failureCode)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.id, id) || other.id == id)&&(identical(other.intent, intent) || other.intent == intent)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.proposal, proposal) || other.proposal == proposal)&&(identical(other.result, result) || other.result == result)&&(identical(other.status, status) || other.status == status)&&(identical(other.transcript, transcript) || other.transcript == transcript)&&(identical(other.unsupportedReason, unsupportedReason) || other.unsupportedReason == unsupportedReason)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(answer),answerError,asrVersion,capturedAt,clientOperationId,createdAt,const DeepCollectionEquality().hash(_detectedIntents),expiresAt,failureCode,failureMessage,id,intent,locale,proposal,result,status,transcript,unsupportedReason,updatedAt]);

@override
String toString() {
  return 'VoiceCommandView(answer: $answer, answerError: $answerError, asrVersion: $asrVersion, capturedAt: $capturedAt, clientOperationId: $clientOperationId, createdAt: $createdAt, detectedIntents: $detectedIntents, expiresAt: $expiresAt, failureCode: $failureCode, failureMessage: $failureMessage, id: $id, intent: $intent, locale: $locale, proposal: $proposal, result: $result, status: $status, transcript: $transcript, unsupportedReason: $unsupportedReason, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$VoiceCommandViewCopyWith<$Res> implements $VoiceCommandViewCopyWith<$Res> {
  factory _$VoiceCommandViewCopyWith(_VoiceCommandView value, $Res Function(_VoiceCommandView) _then) = __$VoiceCommandViewCopyWithImpl;
@override @useResult
$Res call({
 dynamic answer, String? answerError, String? asrVersion, DateTime? capturedAt, String? clientOperationId, DateTime? createdAt, List<String>? detectedIntents, DateTime? expiresAt, String? failureCode, String? failureMessage, String? id, String? intent, String? locale, ProposalView? proposal, ResultView? result, VoiceCommandViewStatus? status, String? transcript, String? unsupportedReason, DateTime? updatedAt
});


@override $ProposalViewCopyWith<$Res>? get proposal;@override $ResultViewCopyWith<$Res>? get result;

}
/// @nodoc
class __$VoiceCommandViewCopyWithImpl<$Res>
    implements _$VoiceCommandViewCopyWith<$Res> {
  __$VoiceCommandViewCopyWithImpl(this._self, this._then);

  final _VoiceCommandView _self;
  final $Res Function(_VoiceCommandView) _then;

/// Create a copy of VoiceCommandView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? answer = freezed,Object? answerError = freezed,Object? asrVersion = freezed,Object? capturedAt = freezed,Object? clientOperationId = freezed,Object? createdAt = freezed,Object? detectedIntents = freezed,Object? expiresAt = freezed,Object? failureCode = freezed,Object? failureMessage = freezed,Object? id = freezed,Object? intent = freezed,Object? locale = freezed,Object? proposal = freezed,Object? result = freezed,Object? status = freezed,Object? transcript = freezed,Object? unsupportedReason = freezed,Object? updatedAt = freezed,}) {
  return _then(_VoiceCommandView(
answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as dynamic,answerError: freezed == answerError ? _self.answerError : answerError // ignore: cast_nullable_to_non_nullable
as String?,asrVersion: freezed == asrVersion ? _self.asrVersion : asrVersion // ignore: cast_nullable_to_non_nullable
as String?,capturedAt: freezed == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,clientOperationId: freezed == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,detectedIntents: freezed == detectedIntents ? _self._detectedIntents : detectedIntents // ignore: cast_nullable_to_non_nullable
as List<String>?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,failureCode: freezed == failureCode ? _self.failureCode : failureCode // ignore: cast_nullable_to_non_nullable
as String?,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,intent: freezed == intent ? _self.intent : intent // ignore: cast_nullable_to_non_nullable
as String?,locale: freezed == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String?,proposal: freezed == proposal ? _self.proposal : proposal // ignore: cast_nullable_to_non_nullable
as ProposalView?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ResultView?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VoiceCommandViewStatus?,transcript: freezed == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String?,unsupportedReason: freezed == unsupportedReason ? _self.unsupportedReason : unsupportedReason // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of VoiceCommandView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProposalViewCopyWith<$Res>? get proposal {
    if (_self.proposal == null) {
    return null;
  }

  return $ProposalViewCopyWith<$Res>(_self.proposal!, (value) {
    return _then(_self.copyWith(proposal: value));
  });
}/// Create a copy of VoiceCommandView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResultViewCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $ResultViewCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
