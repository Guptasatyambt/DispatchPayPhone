// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sms_consent_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SmsConsentView {

 SmsConsentViewConsent? get consent; String? get customerId; String? get customerName; bool? get hasPhone; String? get note; DateTime? get recordedAt; String? get recordedByMembershipId; SmsConsentViewSource? get source;
/// Create a copy of SmsConsentView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SmsConsentViewCopyWith<SmsConsentView> get copyWith => _$SmsConsentViewCopyWithImpl<SmsConsentView>(this as SmsConsentView, _$identity);

  /// Serializes this SmsConsentView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SmsConsentView&&(identical(other.consent, consent) || other.consent == consent)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.hasPhone, hasPhone) || other.hasPhone == hasPhone)&&(identical(other.note, note) || other.note == note)&&(identical(other.recordedAt, recordedAt) || other.recordedAt == recordedAt)&&(identical(other.recordedByMembershipId, recordedByMembershipId) || other.recordedByMembershipId == recordedByMembershipId)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,consent,customerId,customerName,hasPhone,note,recordedAt,recordedByMembershipId,source);

@override
String toString() {
  return 'SmsConsentView(consent: $consent, customerId: $customerId, customerName: $customerName, hasPhone: $hasPhone, note: $note, recordedAt: $recordedAt, recordedByMembershipId: $recordedByMembershipId, source: $source)';
}


}

/// @nodoc
abstract mixin class $SmsConsentViewCopyWith<$Res>  {
  factory $SmsConsentViewCopyWith(SmsConsentView value, $Res Function(SmsConsentView) _then) = _$SmsConsentViewCopyWithImpl;
@useResult
$Res call({
 SmsConsentViewConsent? consent, String? customerId, String? customerName, bool? hasPhone, String? note, DateTime? recordedAt, String? recordedByMembershipId, SmsConsentViewSource? source
});




}
/// @nodoc
class _$SmsConsentViewCopyWithImpl<$Res>
    implements $SmsConsentViewCopyWith<$Res> {
  _$SmsConsentViewCopyWithImpl(this._self, this._then);

  final SmsConsentView _self;
  final $Res Function(SmsConsentView) _then;

/// Create a copy of SmsConsentView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? consent = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? hasPhone = freezed,Object? note = freezed,Object? recordedAt = freezed,Object? recordedByMembershipId = freezed,Object? source = freezed,}) {
  return _then(_self.copyWith(
consent: freezed == consent ? _self.consent : consent // ignore: cast_nullable_to_non_nullable
as SmsConsentViewConsent?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,hasPhone: freezed == hasPhone ? _self.hasPhone : hasPhone // ignore: cast_nullable_to_non_nullable
as bool?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,recordedAt: freezed == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,recordedByMembershipId: freezed == recordedByMembershipId ? _self.recordedByMembershipId : recordedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SmsConsentViewSource?,
  ));
}

}


/// Adds pattern-matching-related methods to [SmsConsentView].
extension SmsConsentViewPatterns on SmsConsentView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SmsConsentView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SmsConsentView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SmsConsentView value)  $default,){
final _that = this;
switch (_that) {
case _SmsConsentView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SmsConsentView value)?  $default,){
final _that = this;
switch (_that) {
case _SmsConsentView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SmsConsentViewConsent? consent,  String? customerId,  String? customerName,  bool? hasPhone,  String? note,  DateTime? recordedAt,  String? recordedByMembershipId,  SmsConsentViewSource? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SmsConsentView() when $default != null:
return $default(_that.consent,_that.customerId,_that.customerName,_that.hasPhone,_that.note,_that.recordedAt,_that.recordedByMembershipId,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SmsConsentViewConsent? consent,  String? customerId,  String? customerName,  bool? hasPhone,  String? note,  DateTime? recordedAt,  String? recordedByMembershipId,  SmsConsentViewSource? source)  $default,) {final _that = this;
switch (_that) {
case _SmsConsentView():
return $default(_that.consent,_that.customerId,_that.customerName,_that.hasPhone,_that.note,_that.recordedAt,_that.recordedByMembershipId,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SmsConsentViewConsent? consent,  String? customerId,  String? customerName,  bool? hasPhone,  String? note,  DateTime? recordedAt,  String? recordedByMembershipId,  SmsConsentViewSource? source)?  $default,) {final _that = this;
switch (_that) {
case _SmsConsentView() when $default != null:
return $default(_that.consent,_that.customerId,_that.customerName,_that.hasPhone,_that.note,_that.recordedAt,_that.recordedByMembershipId,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SmsConsentView implements SmsConsentView {
  const _SmsConsentView({this.consent, this.customerId, this.customerName, this.hasPhone, this.note, this.recordedAt, this.recordedByMembershipId, this.source});
  factory _SmsConsentView.fromJson(Map<String, dynamic> json) => _$SmsConsentViewFromJson(json);

@override final  SmsConsentViewConsent? consent;
@override final  String? customerId;
@override final  String? customerName;
@override final  bool? hasPhone;
@override final  String? note;
@override final  DateTime? recordedAt;
@override final  String? recordedByMembershipId;
@override final  SmsConsentViewSource? source;

/// Create a copy of SmsConsentView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SmsConsentViewCopyWith<_SmsConsentView> get copyWith => __$SmsConsentViewCopyWithImpl<_SmsConsentView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SmsConsentViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SmsConsentView&&(identical(other.consent, consent) || other.consent == consent)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.hasPhone, hasPhone) || other.hasPhone == hasPhone)&&(identical(other.note, note) || other.note == note)&&(identical(other.recordedAt, recordedAt) || other.recordedAt == recordedAt)&&(identical(other.recordedByMembershipId, recordedByMembershipId) || other.recordedByMembershipId == recordedByMembershipId)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,consent,customerId,customerName,hasPhone,note,recordedAt,recordedByMembershipId,source);

@override
String toString() {
  return 'SmsConsentView(consent: $consent, customerId: $customerId, customerName: $customerName, hasPhone: $hasPhone, note: $note, recordedAt: $recordedAt, recordedByMembershipId: $recordedByMembershipId, source: $source)';
}


}

/// @nodoc
abstract mixin class _$SmsConsentViewCopyWith<$Res> implements $SmsConsentViewCopyWith<$Res> {
  factory _$SmsConsentViewCopyWith(_SmsConsentView value, $Res Function(_SmsConsentView) _then) = __$SmsConsentViewCopyWithImpl;
@override @useResult
$Res call({
 SmsConsentViewConsent? consent, String? customerId, String? customerName, bool? hasPhone, String? note, DateTime? recordedAt, String? recordedByMembershipId, SmsConsentViewSource? source
});




}
/// @nodoc
class __$SmsConsentViewCopyWithImpl<$Res>
    implements _$SmsConsentViewCopyWith<$Res> {
  __$SmsConsentViewCopyWithImpl(this._self, this._then);

  final _SmsConsentView _self;
  final $Res Function(_SmsConsentView) _then;

/// Create a copy of SmsConsentView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? consent = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? hasPhone = freezed,Object? note = freezed,Object? recordedAt = freezed,Object? recordedByMembershipId = freezed,Object? source = freezed,}) {
  return _then(_SmsConsentView(
consent: freezed == consent ? _self.consent : consent // ignore: cast_nullable_to_non_nullable
as SmsConsentViewConsent?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,hasPhone: freezed == hasPhone ? _self.hasPhone : hasPhone // ignore: cast_nullable_to_non_nullable
as bool?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,recordedAt: freezed == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,recordedByMembershipId: freezed == recordedByMembershipId ? _self.recordedByMembershipId : recordedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SmsConsentViewSource?,
  ));
}


}

// dart format on
