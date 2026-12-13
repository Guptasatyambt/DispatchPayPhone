// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_credit_assign_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BankCreditAssignRequest {

 List<AllocationRequest>? get allocations;/// a submitted UPI, BANK_TRANSFER or OTHER claim of the customer this credit answers
 String? get claimId; String? get customerId;
/// Create a copy of BankCreditAssignRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankCreditAssignRequestCopyWith<BankCreditAssignRequest> get copyWith => _$BankCreditAssignRequestCopyWithImpl<BankCreditAssignRequest>(this as BankCreditAssignRequest, _$identity);

  /// Serializes this BankCreditAssignRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankCreditAssignRequest&&const DeepCollectionEquality().equals(other.allocations, allocations)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.customerId, customerId) || other.customerId == customerId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(allocations),claimId,customerId);

@override
String toString() {
  return 'BankCreditAssignRequest(allocations: $allocations, claimId: $claimId, customerId: $customerId)';
}


}

/// @nodoc
abstract mixin class $BankCreditAssignRequestCopyWith<$Res>  {
  factory $BankCreditAssignRequestCopyWith(BankCreditAssignRequest value, $Res Function(BankCreditAssignRequest) _then) = _$BankCreditAssignRequestCopyWithImpl;
@useResult
$Res call({
 List<AllocationRequest>? allocations, String? claimId, String? customerId
});




}
/// @nodoc
class _$BankCreditAssignRequestCopyWithImpl<$Res>
    implements $BankCreditAssignRequestCopyWith<$Res> {
  _$BankCreditAssignRequestCopyWithImpl(this._self, this._then);

  final BankCreditAssignRequest _self;
  final $Res Function(BankCreditAssignRequest) _then;

/// Create a copy of BankCreditAssignRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocations = freezed,Object? claimId = freezed,Object? customerId = freezed,}) {
  return _then(_self.copyWith(
allocations: freezed == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationRequest>?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankCreditAssignRequest].
extension BankCreditAssignRequestPatterns on BankCreditAssignRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankCreditAssignRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankCreditAssignRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankCreditAssignRequest value)  $default,){
final _that = this;
switch (_that) {
case _BankCreditAssignRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankCreditAssignRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BankCreditAssignRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AllocationRequest>? allocations,  String? claimId,  String? customerId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankCreditAssignRequest() when $default != null:
return $default(_that.allocations,_that.claimId,_that.customerId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AllocationRequest>? allocations,  String? claimId,  String? customerId)  $default,) {final _that = this;
switch (_that) {
case _BankCreditAssignRequest():
return $default(_that.allocations,_that.claimId,_that.customerId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AllocationRequest>? allocations,  String? claimId,  String? customerId)?  $default,) {final _that = this;
switch (_that) {
case _BankCreditAssignRequest() when $default != null:
return $default(_that.allocations,_that.claimId,_that.customerId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BankCreditAssignRequest implements BankCreditAssignRequest {
  const _BankCreditAssignRequest({final  List<AllocationRequest>? allocations, this.claimId, this.customerId}): _allocations = allocations;
  factory _BankCreditAssignRequest.fromJson(Map<String, dynamic> json) => _$BankCreditAssignRequestFromJson(json);

 final  List<AllocationRequest>? _allocations;
@override List<AllocationRequest>? get allocations {
  final value = _allocations;
  if (value == null) return null;
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// a submitted UPI, BANK_TRANSFER or OTHER claim of the customer this credit answers
@override final  String? claimId;
@override final  String? customerId;

/// Create a copy of BankCreditAssignRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankCreditAssignRequestCopyWith<_BankCreditAssignRequest> get copyWith => __$BankCreditAssignRequestCopyWithImpl<_BankCreditAssignRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankCreditAssignRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankCreditAssignRequest&&const DeepCollectionEquality().equals(other._allocations, _allocations)&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.customerId, customerId) || other.customerId == customerId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_allocations),claimId,customerId);

@override
String toString() {
  return 'BankCreditAssignRequest(allocations: $allocations, claimId: $claimId, customerId: $customerId)';
}


}

/// @nodoc
abstract mixin class _$BankCreditAssignRequestCopyWith<$Res> implements $BankCreditAssignRequestCopyWith<$Res> {
  factory _$BankCreditAssignRequestCopyWith(_BankCreditAssignRequest value, $Res Function(_BankCreditAssignRequest) _then) = __$BankCreditAssignRequestCopyWithImpl;
@override @useResult
$Res call({
 List<AllocationRequest>? allocations, String? claimId, String? customerId
});




}
/// @nodoc
class __$BankCreditAssignRequestCopyWithImpl<$Res>
    implements _$BankCreditAssignRequestCopyWith<$Res> {
  __$BankCreditAssignRequestCopyWithImpl(this._self, this._then);

  final _BankCreditAssignRequest _self;
  final $Res Function(_BankCreditAssignRequest) _then;

/// Create a copy of BankCreditAssignRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocations = freezed,Object? claimId = freezed,Object? customerId = freezed,}) {
  return _then(_BankCreditAssignRequest(
allocations: freezed == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationRequest>?,claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
