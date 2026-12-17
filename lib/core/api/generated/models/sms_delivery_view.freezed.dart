// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sms_delivery_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SmsDeliveryView {

 List<AttemptView>? get attemptLog; int? get attempts; DateTime? get createdAt; String? get customerId; String? get customerName; String? get id; String? get invoiceId; String? get invoiceNumber; String? get lastError; DateTime? get nextAttemptAt; int? get offsetDays; String? get phone; String? get plannedFor; String? get providerMessageId; String? get providerStatus;/// why it is HELD (<code>QUIET_HOURS</code>, <code>DAILY_LIMIT</code>) or SKIPPED (<code>PAID</code>,.
///                <code>NO_CONSENT</code>, <code>NO_PERMISSION</code>, ...).
 String? get reason; String? get ruleId; String? get ruleName; DateTime? get sentAt; SmsDeliveryViewStatus? get status; DateTime? get updatedAt;
/// Create a copy of SmsDeliveryView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SmsDeliveryViewCopyWith<SmsDeliveryView> get copyWith => _$SmsDeliveryViewCopyWithImpl<SmsDeliveryView>(this as SmsDeliveryView, _$identity);

  /// Serializes this SmsDeliveryView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SmsDeliveryView&&const DeepCollectionEquality().equals(other.attemptLog, attemptLog)&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.lastError, lastError) || other.lastError == lastError)&&(identical(other.nextAttemptAt, nextAttemptAt) || other.nextAttemptAt == nextAttemptAt)&&(identical(other.offsetDays, offsetDays) || other.offsetDays == offsetDays)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.plannedFor, plannedFor) || other.plannedFor == plannedFor)&&(identical(other.providerMessageId, providerMessageId) || other.providerMessageId == providerMessageId)&&(identical(other.providerStatus, providerStatus) || other.providerStatus == providerStatus)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.ruleId, ruleId) || other.ruleId == ruleId)&&(identical(other.ruleName, ruleName) || other.ruleName == ruleName)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(attemptLog),attempts,createdAt,customerId,customerName,id,invoiceId,invoiceNumber,lastError,nextAttemptAt,offsetDays,phone,plannedFor,providerMessageId,providerStatus,reason,ruleId,ruleName,sentAt,status,updatedAt]);

@override
String toString() {
  return 'SmsDeliveryView(attemptLog: $attemptLog, attempts: $attempts, createdAt: $createdAt, customerId: $customerId, customerName: $customerName, id: $id, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber, lastError: $lastError, nextAttemptAt: $nextAttemptAt, offsetDays: $offsetDays, phone: $phone, plannedFor: $plannedFor, providerMessageId: $providerMessageId, providerStatus: $providerStatus, reason: $reason, ruleId: $ruleId, ruleName: $ruleName, sentAt: $sentAt, status: $status, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $SmsDeliveryViewCopyWith<$Res>  {
  factory $SmsDeliveryViewCopyWith(SmsDeliveryView value, $Res Function(SmsDeliveryView) _then) = _$SmsDeliveryViewCopyWithImpl;
@useResult
$Res call({
 List<AttemptView>? attemptLog, int? attempts, DateTime? createdAt, String? customerId, String? customerName, String? id, String? invoiceId, String? invoiceNumber, String? lastError, DateTime? nextAttemptAt, int? offsetDays, String? phone, String? plannedFor, String? providerMessageId, String? providerStatus, String? reason, String? ruleId, String? ruleName, DateTime? sentAt, SmsDeliveryViewStatus? status, DateTime? updatedAt
});




}
/// @nodoc
class _$SmsDeliveryViewCopyWithImpl<$Res>
    implements $SmsDeliveryViewCopyWith<$Res> {
  _$SmsDeliveryViewCopyWithImpl(this._self, this._then);

  final SmsDeliveryView _self;
  final $Res Function(SmsDeliveryView) _then;

/// Create a copy of SmsDeliveryView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attemptLog = freezed,Object? attempts = freezed,Object? createdAt = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? id = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,Object? lastError = freezed,Object? nextAttemptAt = freezed,Object? offsetDays = freezed,Object? phone = freezed,Object? plannedFor = freezed,Object? providerMessageId = freezed,Object? providerStatus = freezed,Object? reason = freezed,Object? ruleId = freezed,Object? ruleName = freezed,Object? sentAt = freezed,Object? status = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
attemptLog: freezed == attemptLog ? _self.attemptLog : attemptLog // ignore: cast_nullable_to_non_nullable
as List<AttemptView>?,attempts: freezed == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,nextAttemptAt: freezed == nextAttemptAt ? _self.nextAttemptAt : nextAttemptAt // ignore: cast_nullable_to_non_nullable
as DateTime?,offsetDays: freezed == offsetDays ? _self.offsetDays : offsetDays // ignore: cast_nullable_to_non_nullable
as int?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,plannedFor: freezed == plannedFor ? _self.plannedFor : plannedFor // ignore: cast_nullable_to_non_nullable
as String?,providerMessageId: freezed == providerMessageId ? _self.providerMessageId : providerMessageId // ignore: cast_nullable_to_non_nullable
as String?,providerStatus: freezed == providerStatus ? _self.providerStatus : providerStatus // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,ruleId: freezed == ruleId ? _self.ruleId : ruleId // ignore: cast_nullable_to_non_nullable
as String?,ruleName: freezed == ruleName ? _self.ruleName : ruleName // ignore: cast_nullable_to_non_nullable
as String?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SmsDeliveryViewStatus?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SmsDeliveryView].
extension SmsDeliveryViewPatterns on SmsDeliveryView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SmsDeliveryView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SmsDeliveryView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SmsDeliveryView value)  $default,){
final _that = this;
switch (_that) {
case _SmsDeliveryView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SmsDeliveryView value)?  $default,){
final _that = this;
switch (_that) {
case _SmsDeliveryView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AttemptView>? attemptLog,  int? attempts,  DateTime? createdAt,  String? customerId,  String? customerName,  String? id,  String? invoiceId,  String? invoiceNumber,  String? lastError,  DateTime? nextAttemptAt,  int? offsetDays,  String? phone,  String? plannedFor,  String? providerMessageId,  String? providerStatus,  String? reason,  String? ruleId,  String? ruleName,  DateTime? sentAt,  SmsDeliveryViewStatus? status,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SmsDeliveryView() when $default != null:
return $default(_that.attemptLog,_that.attempts,_that.createdAt,_that.customerId,_that.customerName,_that.id,_that.invoiceId,_that.invoiceNumber,_that.lastError,_that.nextAttemptAt,_that.offsetDays,_that.phone,_that.plannedFor,_that.providerMessageId,_that.providerStatus,_that.reason,_that.ruleId,_that.ruleName,_that.sentAt,_that.status,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AttemptView>? attemptLog,  int? attempts,  DateTime? createdAt,  String? customerId,  String? customerName,  String? id,  String? invoiceId,  String? invoiceNumber,  String? lastError,  DateTime? nextAttemptAt,  int? offsetDays,  String? phone,  String? plannedFor,  String? providerMessageId,  String? providerStatus,  String? reason,  String? ruleId,  String? ruleName,  DateTime? sentAt,  SmsDeliveryViewStatus? status,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SmsDeliveryView():
return $default(_that.attemptLog,_that.attempts,_that.createdAt,_that.customerId,_that.customerName,_that.id,_that.invoiceId,_that.invoiceNumber,_that.lastError,_that.nextAttemptAt,_that.offsetDays,_that.phone,_that.plannedFor,_that.providerMessageId,_that.providerStatus,_that.reason,_that.ruleId,_that.ruleName,_that.sentAt,_that.status,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AttemptView>? attemptLog,  int? attempts,  DateTime? createdAt,  String? customerId,  String? customerName,  String? id,  String? invoiceId,  String? invoiceNumber,  String? lastError,  DateTime? nextAttemptAt,  int? offsetDays,  String? phone,  String? plannedFor,  String? providerMessageId,  String? providerStatus,  String? reason,  String? ruleId,  String? ruleName,  DateTime? sentAt,  SmsDeliveryViewStatus? status,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SmsDeliveryView() when $default != null:
return $default(_that.attemptLog,_that.attempts,_that.createdAt,_that.customerId,_that.customerName,_that.id,_that.invoiceId,_that.invoiceNumber,_that.lastError,_that.nextAttemptAt,_that.offsetDays,_that.phone,_that.plannedFor,_that.providerMessageId,_that.providerStatus,_that.reason,_that.ruleId,_that.ruleName,_that.sentAt,_that.status,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SmsDeliveryView implements SmsDeliveryView {
  const _SmsDeliveryView({final  List<AttemptView>? attemptLog, this.attempts, this.createdAt, this.customerId, this.customerName, this.id, this.invoiceId, this.invoiceNumber, this.lastError, this.nextAttemptAt, this.offsetDays, this.phone, this.plannedFor, this.providerMessageId, this.providerStatus, this.reason, this.ruleId, this.ruleName, this.sentAt, this.status, this.updatedAt}): _attemptLog = attemptLog;
  factory _SmsDeliveryView.fromJson(Map<String, dynamic> json) => _$SmsDeliveryViewFromJson(json);

 final  List<AttemptView>? _attemptLog;
@override List<AttemptView>? get attemptLog {
  final value = _attemptLog;
  if (value == null) return null;
  if (_attemptLog is EqualUnmodifiableListView) return _attemptLog;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? attempts;
@override final  DateTime? createdAt;
@override final  String? customerId;
@override final  String? customerName;
@override final  String? id;
@override final  String? invoiceId;
@override final  String? invoiceNumber;
@override final  String? lastError;
@override final  DateTime? nextAttemptAt;
@override final  int? offsetDays;
@override final  String? phone;
@override final  String? plannedFor;
@override final  String? providerMessageId;
@override final  String? providerStatus;
/// why it is HELD (<code>QUIET_HOURS</code>, <code>DAILY_LIMIT</code>) or SKIPPED (<code>PAID</code>,.
///                <code>NO_CONSENT</code>, <code>NO_PERMISSION</code>, ...).
@override final  String? reason;
@override final  String? ruleId;
@override final  String? ruleName;
@override final  DateTime? sentAt;
@override final  SmsDeliveryViewStatus? status;
@override final  DateTime? updatedAt;

/// Create a copy of SmsDeliveryView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SmsDeliveryViewCopyWith<_SmsDeliveryView> get copyWith => __$SmsDeliveryViewCopyWithImpl<_SmsDeliveryView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SmsDeliveryViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SmsDeliveryView&&const DeepCollectionEquality().equals(other._attemptLog, _attemptLog)&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.lastError, lastError) || other.lastError == lastError)&&(identical(other.nextAttemptAt, nextAttemptAt) || other.nextAttemptAt == nextAttemptAt)&&(identical(other.offsetDays, offsetDays) || other.offsetDays == offsetDays)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.plannedFor, plannedFor) || other.plannedFor == plannedFor)&&(identical(other.providerMessageId, providerMessageId) || other.providerMessageId == providerMessageId)&&(identical(other.providerStatus, providerStatus) || other.providerStatus == providerStatus)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.ruleId, ruleId) || other.ruleId == ruleId)&&(identical(other.ruleName, ruleName) || other.ruleName == ruleName)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_attemptLog),attempts,createdAt,customerId,customerName,id,invoiceId,invoiceNumber,lastError,nextAttemptAt,offsetDays,phone,plannedFor,providerMessageId,providerStatus,reason,ruleId,ruleName,sentAt,status,updatedAt]);

@override
String toString() {
  return 'SmsDeliveryView(attemptLog: $attemptLog, attempts: $attempts, createdAt: $createdAt, customerId: $customerId, customerName: $customerName, id: $id, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber, lastError: $lastError, nextAttemptAt: $nextAttemptAt, offsetDays: $offsetDays, phone: $phone, plannedFor: $plannedFor, providerMessageId: $providerMessageId, providerStatus: $providerStatus, reason: $reason, ruleId: $ruleId, ruleName: $ruleName, sentAt: $sentAt, status: $status, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SmsDeliveryViewCopyWith<$Res> implements $SmsDeliveryViewCopyWith<$Res> {
  factory _$SmsDeliveryViewCopyWith(_SmsDeliveryView value, $Res Function(_SmsDeliveryView) _then) = __$SmsDeliveryViewCopyWithImpl;
@override @useResult
$Res call({
 List<AttemptView>? attemptLog, int? attempts, DateTime? createdAt, String? customerId, String? customerName, String? id, String? invoiceId, String? invoiceNumber, String? lastError, DateTime? nextAttemptAt, int? offsetDays, String? phone, String? plannedFor, String? providerMessageId, String? providerStatus, String? reason, String? ruleId, String? ruleName, DateTime? sentAt, SmsDeliveryViewStatus? status, DateTime? updatedAt
});




}
/// @nodoc
class __$SmsDeliveryViewCopyWithImpl<$Res>
    implements _$SmsDeliveryViewCopyWith<$Res> {
  __$SmsDeliveryViewCopyWithImpl(this._self, this._then);

  final _SmsDeliveryView _self;
  final $Res Function(_SmsDeliveryView) _then;

/// Create a copy of SmsDeliveryView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attemptLog = freezed,Object? attempts = freezed,Object? createdAt = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? id = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,Object? lastError = freezed,Object? nextAttemptAt = freezed,Object? offsetDays = freezed,Object? phone = freezed,Object? plannedFor = freezed,Object? providerMessageId = freezed,Object? providerStatus = freezed,Object? reason = freezed,Object? ruleId = freezed,Object? ruleName = freezed,Object? sentAt = freezed,Object? status = freezed,Object? updatedAt = freezed,}) {
  return _then(_SmsDeliveryView(
attemptLog: freezed == attemptLog ? _self._attemptLog : attemptLog // ignore: cast_nullable_to_non_nullable
as List<AttemptView>?,attempts: freezed == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,nextAttemptAt: freezed == nextAttemptAt ? _self.nextAttemptAt : nextAttemptAt // ignore: cast_nullable_to_non_nullable
as DateTime?,offsetDays: freezed == offsetDays ? _self.offsetDays : offsetDays // ignore: cast_nullable_to_non_nullable
as int?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,plannedFor: freezed == plannedFor ? _self.plannedFor : plannedFor // ignore: cast_nullable_to_non_nullable
as String?,providerMessageId: freezed == providerMessageId ? _self.providerMessageId : providerMessageId // ignore: cast_nullable_to_non_nullable
as String?,providerStatus: freezed == providerStatus ? _self.providerStatus : providerStatus // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,ruleId: freezed == ruleId ? _self.ruleId : ruleId // ignore: cast_nullable_to_non_nullable
as String?,ruleName: freezed == ruleName ? _self.ruleName : ruleName // ignore: cast_nullable_to_non_nullable
as String?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SmsDeliveryViewStatus?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
