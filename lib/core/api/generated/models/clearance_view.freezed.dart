// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clearance_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClearanceView {

 List<AllocationView>? get allocations; String? get bankReference; DateTime? get clearedAt; String? get clearedByMembershipId; String? get clearedOn; String? get paymentId; String? get paymentNumber; ClearanceViewPaymentStatus? get paymentStatus; int? get presentation;
/// Create a copy of ClearanceView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClearanceViewCopyWith<ClearanceView> get copyWith => _$ClearanceViewCopyWithImpl<ClearanceView>(this as ClearanceView, _$identity);

  /// Serializes this ClearanceView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearanceView&&const DeepCollectionEquality().equals(other.allocations, allocations)&&(identical(other.bankReference, bankReference) || other.bankReference == bankReference)&&(identical(other.clearedAt, clearedAt) || other.clearedAt == clearedAt)&&(identical(other.clearedByMembershipId, clearedByMembershipId) || other.clearedByMembershipId == clearedByMembershipId)&&(identical(other.clearedOn, clearedOn) || other.clearedOn == clearedOn)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.paymentNumber, paymentNumber) || other.paymentNumber == paymentNumber)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.presentation, presentation) || other.presentation == presentation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(allocations),bankReference,clearedAt,clearedByMembershipId,clearedOn,paymentId,paymentNumber,paymentStatus,presentation);

@override
String toString() {
  return 'ClearanceView(allocations: $allocations, bankReference: $bankReference, clearedAt: $clearedAt, clearedByMembershipId: $clearedByMembershipId, clearedOn: $clearedOn, paymentId: $paymentId, paymentNumber: $paymentNumber, paymentStatus: $paymentStatus, presentation: $presentation)';
}


}

/// @nodoc
abstract mixin class $ClearanceViewCopyWith<$Res>  {
  factory $ClearanceViewCopyWith(ClearanceView value, $Res Function(ClearanceView) _then) = _$ClearanceViewCopyWithImpl;
@useResult
$Res call({
 List<AllocationView>? allocations, String? bankReference, DateTime? clearedAt, String? clearedByMembershipId, String? clearedOn, String? paymentId, String? paymentNumber, ClearanceViewPaymentStatus? paymentStatus, int? presentation
});




}
/// @nodoc
class _$ClearanceViewCopyWithImpl<$Res>
    implements $ClearanceViewCopyWith<$Res> {
  _$ClearanceViewCopyWithImpl(this._self, this._then);

  final ClearanceView _self;
  final $Res Function(ClearanceView) _then;

/// Create a copy of ClearanceView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocations = freezed,Object? bankReference = freezed,Object? clearedAt = freezed,Object? clearedByMembershipId = freezed,Object? clearedOn = freezed,Object? paymentId = freezed,Object? paymentNumber = freezed,Object? paymentStatus = freezed,Object? presentation = freezed,}) {
  return _then(_self.copyWith(
allocations: freezed == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationView>?,bankReference: freezed == bankReference ? _self.bankReference : bankReference // ignore: cast_nullable_to_non_nullable
as String?,clearedAt: freezed == clearedAt ? _self.clearedAt : clearedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,clearedByMembershipId: freezed == clearedByMembershipId ? _self.clearedByMembershipId : clearedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,clearedOn: freezed == clearedOn ? _self.clearedOn : clearedOn // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,paymentNumber: freezed == paymentNumber ? _self.paymentNumber : paymentNumber // ignore: cast_nullable_to_non_nullable
as String?,paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as ClearanceViewPaymentStatus?,presentation: freezed == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClearanceView].
extension ClearanceViewPatterns on ClearanceView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClearanceView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClearanceView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClearanceView value)  $default,){
final _that = this;
switch (_that) {
case _ClearanceView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClearanceView value)?  $default,){
final _that = this;
switch (_that) {
case _ClearanceView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AllocationView>? allocations,  String? bankReference,  DateTime? clearedAt,  String? clearedByMembershipId,  String? clearedOn,  String? paymentId,  String? paymentNumber,  ClearanceViewPaymentStatus? paymentStatus,  int? presentation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClearanceView() when $default != null:
return $default(_that.allocations,_that.bankReference,_that.clearedAt,_that.clearedByMembershipId,_that.clearedOn,_that.paymentId,_that.paymentNumber,_that.paymentStatus,_that.presentation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AllocationView>? allocations,  String? bankReference,  DateTime? clearedAt,  String? clearedByMembershipId,  String? clearedOn,  String? paymentId,  String? paymentNumber,  ClearanceViewPaymentStatus? paymentStatus,  int? presentation)  $default,) {final _that = this;
switch (_that) {
case _ClearanceView():
return $default(_that.allocations,_that.bankReference,_that.clearedAt,_that.clearedByMembershipId,_that.clearedOn,_that.paymentId,_that.paymentNumber,_that.paymentStatus,_that.presentation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AllocationView>? allocations,  String? bankReference,  DateTime? clearedAt,  String? clearedByMembershipId,  String? clearedOn,  String? paymentId,  String? paymentNumber,  ClearanceViewPaymentStatus? paymentStatus,  int? presentation)?  $default,) {final _that = this;
switch (_that) {
case _ClearanceView() when $default != null:
return $default(_that.allocations,_that.bankReference,_that.clearedAt,_that.clearedByMembershipId,_that.clearedOn,_that.paymentId,_that.paymentNumber,_that.paymentStatus,_that.presentation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClearanceView implements ClearanceView {
  const _ClearanceView({final  List<AllocationView>? allocations, this.bankReference, this.clearedAt, this.clearedByMembershipId, this.clearedOn, this.paymentId, this.paymentNumber, this.paymentStatus, this.presentation}): _allocations = allocations;
  factory _ClearanceView.fromJson(Map<String, dynamic> json) => _$ClearanceViewFromJson(json);

 final  List<AllocationView>? _allocations;
@override List<AllocationView>? get allocations {
  final value = _allocations;
  if (value == null) return null;
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? bankReference;
@override final  DateTime? clearedAt;
@override final  String? clearedByMembershipId;
@override final  String? clearedOn;
@override final  String? paymentId;
@override final  String? paymentNumber;
@override final  ClearanceViewPaymentStatus? paymentStatus;
@override final  int? presentation;

/// Create a copy of ClearanceView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClearanceViewCopyWith<_ClearanceView> get copyWith => __$ClearanceViewCopyWithImpl<_ClearanceView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClearanceViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearanceView&&const DeepCollectionEquality().equals(other._allocations, _allocations)&&(identical(other.bankReference, bankReference) || other.bankReference == bankReference)&&(identical(other.clearedAt, clearedAt) || other.clearedAt == clearedAt)&&(identical(other.clearedByMembershipId, clearedByMembershipId) || other.clearedByMembershipId == clearedByMembershipId)&&(identical(other.clearedOn, clearedOn) || other.clearedOn == clearedOn)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.paymentNumber, paymentNumber) || other.paymentNumber == paymentNumber)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.presentation, presentation) || other.presentation == presentation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_allocations),bankReference,clearedAt,clearedByMembershipId,clearedOn,paymentId,paymentNumber,paymentStatus,presentation);

@override
String toString() {
  return 'ClearanceView(allocations: $allocations, bankReference: $bankReference, clearedAt: $clearedAt, clearedByMembershipId: $clearedByMembershipId, clearedOn: $clearedOn, paymentId: $paymentId, paymentNumber: $paymentNumber, paymentStatus: $paymentStatus, presentation: $presentation)';
}


}

/// @nodoc
abstract mixin class _$ClearanceViewCopyWith<$Res> implements $ClearanceViewCopyWith<$Res> {
  factory _$ClearanceViewCopyWith(_ClearanceView value, $Res Function(_ClearanceView) _then) = __$ClearanceViewCopyWithImpl;
@override @useResult
$Res call({
 List<AllocationView>? allocations, String? bankReference, DateTime? clearedAt, String? clearedByMembershipId, String? clearedOn, String? paymentId, String? paymentNumber, ClearanceViewPaymentStatus? paymentStatus, int? presentation
});




}
/// @nodoc
class __$ClearanceViewCopyWithImpl<$Res>
    implements _$ClearanceViewCopyWith<$Res> {
  __$ClearanceViewCopyWithImpl(this._self, this._then);

  final _ClearanceView _self;
  final $Res Function(_ClearanceView) _then;

/// Create a copy of ClearanceView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocations = freezed,Object? bankReference = freezed,Object? clearedAt = freezed,Object? clearedByMembershipId = freezed,Object? clearedOn = freezed,Object? paymentId = freezed,Object? paymentNumber = freezed,Object? paymentStatus = freezed,Object? presentation = freezed,}) {
  return _then(_ClearanceView(
allocations: freezed == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationView>?,bankReference: freezed == bankReference ? _self.bankReference : bankReference // ignore: cast_nullable_to_non_nullable
as String?,clearedAt: freezed == clearedAt ? _self.clearedAt : clearedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,clearedByMembershipId: freezed == clearedByMembershipId ? _self.clearedByMembershipId : clearedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,clearedOn: freezed == clearedOn ? _self.clearedOn : clearedOn // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,paymentNumber: freezed == paymentNumber ? _self.paymentNumber : paymentNumber // ignore: cast_nullable_to_non_nullable
as String?,paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as ClearanceViewPaymentStatus?,presentation: freezed == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
