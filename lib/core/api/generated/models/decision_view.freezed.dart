// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'decision_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DecisionView {

/// the allocation the approval made (its current state)
 AllocationDetailView? get allocation;/// paise allocated when approved
 int? get amount; DateTime? get decidedAt; String? get decidedByMembershipId; DecisionViewDecision? get decision; String? get id; String? get invoiceId; String? get invoiceNumber; String? get paymentId; String? get reason; String? get recordId; List<String>? get rules; String? get rulesVersion; DecisionViewStrength? get strength;
/// Create a copy of DecisionView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DecisionViewCopyWith<DecisionView> get copyWith => _$DecisionViewCopyWithImpl<DecisionView>(this as DecisionView, _$identity);

  /// Serializes this DecisionView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DecisionView&&(identical(other.allocation, allocation) || other.allocation == allocation)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decidedByMembershipId, decidedByMembershipId) || other.decidedByMembershipId == decidedByMembershipId)&&(identical(other.decision, decision) || other.decision == decision)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.recordId, recordId) || other.recordId == recordId)&&const DeepCollectionEquality().equals(other.rules, rules)&&(identical(other.rulesVersion, rulesVersion) || other.rulesVersion == rulesVersion)&&(identical(other.strength, strength) || other.strength == strength));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocation,amount,decidedAt,decidedByMembershipId,decision,id,invoiceId,invoiceNumber,paymentId,reason,recordId,const DeepCollectionEquality().hash(rules),rulesVersion,strength);

@override
String toString() {
  return 'DecisionView(allocation: $allocation, amount: $amount, decidedAt: $decidedAt, decidedByMembershipId: $decidedByMembershipId, decision: $decision, id: $id, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber, paymentId: $paymentId, reason: $reason, recordId: $recordId, rules: $rules, rulesVersion: $rulesVersion, strength: $strength)';
}


}

/// @nodoc
abstract mixin class $DecisionViewCopyWith<$Res>  {
  factory $DecisionViewCopyWith(DecisionView value, $Res Function(DecisionView) _then) = _$DecisionViewCopyWithImpl;
@useResult
$Res call({
 AllocationDetailView? allocation, int? amount, DateTime? decidedAt, String? decidedByMembershipId, DecisionViewDecision? decision, String? id, String? invoiceId, String? invoiceNumber, String? paymentId, String? reason, String? recordId, List<String>? rules, String? rulesVersion, DecisionViewStrength? strength
});


$AllocationDetailViewCopyWith<$Res>? get allocation;

}
/// @nodoc
class _$DecisionViewCopyWithImpl<$Res>
    implements $DecisionViewCopyWith<$Res> {
  _$DecisionViewCopyWithImpl(this._self, this._then);

  final DecisionView _self;
  final $Res Function(DecisionView) _then;

/// Create a copy of DecisionView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocation = freezed,Object? amount = freezed,Object? decidedAt = freezed,Object? decidedByMembershipId = freezed,Object? decision = freezed,Object? id = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,Object? paymentId = freezed,Object? reason = freezed,Object? recordId = freezed,Object? rules = freezed,Object? rulesVersion = freezed,Object? strength = freezed,}) {
  return _then(_self.copyWith(
allocation: freezed == allocation ? _self.allocation : allocation // ignore: cast_nullable_to_non_nullable
as AllocationDetailView?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedByMembershipId: freezed == decidedByMembershipId ? _self.decidedByMembershipId : decidedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,decision: freezed == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as DecisionViewDecision?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,recordId: freezed == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as String?,rules: freezed == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<String>?,rulesVersion: freezed == rulesVersion ? _self.rulesVersion : rulesVersion // ignore: cast_nullable_to_non_nullable
as String?,strength: freezed == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as DecisionViewStrength?,
  ));
}
/// Create a copy of DecisionView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AllocationDetailViewCopyWith<$Res>? get allocation {
    if (_self.allocation == null) {
    return null;
  }

  return $AllocationDetailViewCopyWith<$Res>(_self.allocation!, (value) {
    return _then(_self.copyWith(allocation: value));
  });
}
}


/// Adds pattern-matching-related methods to [DecisionView].
extension DecisionViewPatterns on DecisionView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DecisionView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DecisionView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DecisionView value)  $default,){
final _that = this;
switch (_that) {
case _DecisionView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DecisionView value)?  $default,){
final _that = this;
switch (_that) {
case _DecisionView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AllocationDetailView? allocation,  int? amount,  DateTime? decidedAt,  String? decidedByMembershipId,  DecisionViewDecision? decision,  String? id,  String? invoiceId,  String? invoiceNumber,  String? paymentId,  String? reason,  String? recordId,  List<String>? rules,  String? rulesVersion,  DecisionViewStrength? strength)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DecisionView() when $default != null:
return $default(_that.allocation,_that.amount,_that.decidedAt,_that.decidedByMembershipId,_that.decision,_that.id,_that.invoiceId,_that.invoiceNumber,_that.paymentId,_that.reason,_that.recordId,_that.rules,_that.rulesVersion,_that.strength);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AllocationDetailView? allocation,  int? amount,  DateTime? decidedAt,  String? decidedByMembershipId,  DecisionViewDecision? decision,  String? id,  String? invoiceId,  String? invoiceNumber,  String? paymentId,  String? reason,  String? recordId,  List<String>? rules,  String? rulesVersion,  DecisionViewStrength? strength)  $default,) {final _that = this;
switch (_that) {
case _DecisionView():
return $default(_that.allocation,_that.amount,_that.decidedAt,_that.decidedByMembershipId,_that.decision,_that.id,_that.invoiceId,_that.invoiceNumber,_that.paymentId,_that.reason,_that.recordId,_that.rules,_that.rulesVersion,_that.strength);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AllocationDetailView? allocation,  int? amount,  DateTime? decidedAt,  String? decidedByMembershipId,  DecisionViewDecision? decision,  String? id,  String? invoiceId,  String? invoiceNumber,  String? paymentId,  String? reason,  String? recordId,  List<String>? rules,  String? rulesVersion,  DecisionViewStrength? strength)?  $default,) {final _that = this;
switch (_that) {
case _DecisionView() when $default != null:
return $default(_that.allocation,_that.amount,_that.decidedAt,_that.decidedByMembershipId,_that.decision,_that.id,_that.invoiceId,_that.invoiceNumber,_that.paymentId,_that.reason,_that.recordId,_that.rules,_that.rulesVersion,_that.strength);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DecisionView implements DecisionView {
  const _DecisionView({this.allocation, this.amount, this.decidedAt, this.decidedByMembershipId, this.decision, this.id, this.invoiceId, this.invoiceNumber, this.paymentId, this.reason, this.recordId, final  List<String>? rules, this.rulesVersion, this.strength}): _rules = rules;
  factory _DecisionView.fromJson(Map<String, dynamic> json) => _$DecisionViewFromJson(json);

/// the allocation the approval made (its current state)
@override final  AllocationDetailView? allocation;
/// paise allocated when approved
@override final  int? amount;
@override final  DateTime? decidedAt;
@override final  String? decidedByMembershipId;
@override final  DecisionViewDecision? decision;
@override final  String? id;
@override final  String? invoiceId;
@override final  String? invoiceNumber;
@override final  String? paymentId;
@override final  String? reason;
@override final  String? recordId;
 final  List<String>? _rules;
@override List<String>? get rules {
  final value = _rules;
  if (value == null) return null;
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? rulesVersion;
@override final  DecisionViewStrength? strength;

/// Create a copy of DecisionView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DecisionViewCopyWith<_DecisionView> get copyWith => __$DecisionViewCopyWithImpl<_DecisionView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DecisionViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DecisionView&&(identical(other.allocation, allocation) || other.allocation == allocation)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decidedByMembershipId, decidedByMembershipId) || other.decidedByMembershipId == decidedByMembershipId)&&(identical(other.decision, decision) || other.decision == decision)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.recordId, recordId) || other.recordId == recordId)&&const DeepCollectionEquality().equals(other._rules, _rules)&&(identical(other.rulesVersion, rulesVersion) || other.rulesVersion == rulesVersion)&&(identical(other.strength, strength) || other.strength == strength));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocation,amount,decidedAt,decidedByMembershipId,decision,id,invoiceId,invoiceNumber,paymentId,reason,recordId,const DeepCollectionEquality().hash(_rules),rulesVersion,strength);

@override
String toString() {
  return 'DecisionView(allocation: $allocation, amount: $amount, decidedAt: $decidedAt, decidedByMembershipId: $decidedByMembershipId, decision: $decision, id: $id, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber, paymentId: $paymentId, reason: $reason, recordId: $recordId, rules: $rules, rulesVersion: $rulesVersion, strength: $strength)';
}


}

/// @nodoc
abstract mixin class _$DecisionViewCopyWith<$Res> implements $DecisionViewCopyWith<$Res> {
  factory _$DecisionViewCopyWith(_DecisionView value, $Res Function(_DecisionView) _then) = __$DecisionViewCopyWithImpl;
@override @useResult
$Res call({
 AllocationDetailView? allocation, int? amount, DateTime? decidedAt, String? decidedByMembershipId, DecisionViewDecision? decision, String? id, String? invoiceId, String? invoiceNumber, String? paymentId, String? reason, String? recordId, List<String>? rules, String? rulesVersion, DecisionViewStrength? strength
});


@override $AllocationDetailViewCopyWith<$Res>? get allocation;

}
/// @nodoc
class __$DecisionViewCopyWithImpl<$Res>
    implements _$DecisionViewCopyWith<$Res> {
  __$DecisionViewCopyWithImpl(this._self, this._then);

  final _DecisionView _self;
  final $Res Function(_DecisionView) _then;

/// Create a copy of DecisionView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocation = freezed,Object? amount = freezed,Object? decidedAt = freezed,Object? decidedByMembershipId = freezed,Object? decision = freezed,Object? id = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,Object? paymentId = freezed,Object? reason = freezed,Object? recordId = freezed,Object? rules = freezed,Object? rulesVersion = freezed,Object? strength = freezed,}) {
  return _then(_DecisionView(
allocation: freezed == allocation ? _self.allocation : allocation // ignore: cast_nullable_to_non_nullable
as AllocationDetailView?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedByMembershipId: freezed == decidedByMembershipId ? _self.decidedByMembershipId : decidedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,decision: freezed == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as DecisionViewDecision?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,recordId: freezed == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as String?,rules: freezed == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<String>?,rulesVersion: freezed == rulesVersion ? _self.rulesVersion : rulesVersion // ignore: cast_nullable_to_non_nullable
as String?,strength: freezed == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as DecisionViewStrength?,
  ));
}

/// Create a copy of DecisionView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AllocationDetailViewCopyWith<$Res>? get allocation {
    if (_self.allocation == null) {
    return null;
  }

  return $AllocationDetailViewCopyWith<$Res>(_self.allocation!, (value) {
    return _then(_self.copyWith(allocation: value));
  });
}
}

// dart format on
