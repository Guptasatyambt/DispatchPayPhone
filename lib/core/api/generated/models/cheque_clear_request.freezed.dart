// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cheque_clear_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChequeClearRequest {

/// parts of the cheque applied to the customer's open invoices; needs.
///                       <code>ALLOCATION_MANAGE</code>.
 List<AllocationRequest>? get allocations;/// the bank's reference for the credit; one reference clears one cheque
 String? get bankReference;/// the date the bank credited it; today when omitted, never before the cheque date
 String? get clearedOn;
/// Create a copy of ChequeClearRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChequeClearRequestCopyWith<ChequeClearRequest> get copyWith => _$ChequeClearRequestCopyWithImpl<ChequeClearRequest>(this as ChequeClearRequest, _$identity);

  /// Serializes this ChequeClearRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChequeClearRequest&&const DeepCollectionEquality().equals(other.allocations, allocations)&&(identical(other.bankReference, bankReference) || other.bankReference == bankReference)&&(identical(other.clearedOn, clearedOn) || other.clearedOn == clearedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(allocations),bankReference,clearedOn);

@override
String toString() {
  return 'ChequeClearRequest(allocations: $allocations, bankReference: $bankReference, clearedOn: $clearedOn)';
}


}

/// @nodoc
abstract mixin class $ChequeClearRequestCopyWith<$Res>  {
  factory $ChequeClearRequestCopyWith(ChequeClearRequest value, $Res Function(ChequeClearRequest) _then) = _$ChequeClearRequestCopyWithImpl;
@useResult
$Res call({
 List<AllocationRequest>? allocations, String? bankReference, String? clearedOn
});




}
/// @nodoc
class _$ChequeClearRequestCopyWithImpl<$Res>
    implements $ChequeClearRequestCopyWith<$Res> {
  _$ChequeClearRequestCopyWithImpl(this._self, this._then);

  final ChequeClearRequest _self;
  final $Res Function(ChequeClearRequest) _then;

/// Create a copy of ChequeClearRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocations = freezed,Object? bankReference = freezed,Object? clearedOn = freezed,}) {
  return _then(_self.copyWith(
allocations: freezed == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationRequest>?,bankReference: freezed == bankReference ? _self.bankReference : bankReference // ignore: cast_nullable_to_non_nullable
as String?,clearedOn: freezed == clearedOn ? _self.clearedOn : clearedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChequeClearRequest].
extension ChequeClearRequestPatterns on ChequeClearRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChequeClearRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChequeClearRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChequeClearRequest value)  $default,){
final _that = this;
switch (_that) {
case _ChequeClearRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChequeClearRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ChequeClearRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AllocationRequest>? allocations,  String? bankReference,  String? clearedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChequeClearRequest() when $default != null:
return $default(_that.allocations,_that.bankReference,_that.clearedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AllocationRequest>? allocations,  String? bankReference,  String? clearedOn)  $default,) {final _that = this;
switch (_that) {
case _ChequeClearRequest():
return $default(_that.allocations,_that.bankReference,_that.clearedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AllocationRequest>? allocations,  String? bankReference,  String? clearedOn)?  $default,) {final _that = this;
switch (_that) {
case _ChequeClearRequest() when $default != null:
return $default(_that.allocations,_that.bankReference,_that.clearedOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChequeClearRequest implements ChequeClearRequest {
  const _ChequeClearRequest({final  List<AllocationRequest>? allocations, this.bankReference, this.clearedOn}): _allocations = allocations;
  factory _ChequeClearRequest.fromJson(Map<String, dynamic> json) => _$ChequeClearRequestFromJson(json);

/// parts of the cheque applied to the customer's open invoices; needs.
///                       <code>ALLOCATION_MANAGE</code>.
 final  List<AllocationRequest>? _allocations;
/// parts of the cheque applied to the customer's open invoices; needs.
///                       <code>ALLOCATION_MANAGE</code>.
@override List<AllocationRequest>? get allocations {
  final value = _allocations;
  if (value == null) return null;
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// the bank's reference for the credit; one reference clears one cheque
@override final  String? bankReference;
/// the date the bank credited it; today when omitted, never before the cheque date
@override final  String? clearedOn;

/// Create a copy of ChequeClearRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChequeClearRequestCopyWith<_ChequeClearRequest> get copyWith => __$ChequeClearRequestCopyWithImpl<_ChequeClearRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChequeClearRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChequeClearRequest&&const DeepCollectionEquality().equals(other._allocations, _allocations)&&(identical(other.bankReference, bankReference) || other.bankReference == bankReference)&&(identical(other.clearedOn, clearedOn) || other.clearedOn == clearedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_allocations),bankReference,clearedOn);

@override
String toString() {
  return 'ChequeClearRequest(allocations: $allocations, bankReference: $bankReference, clearedOn: $clearedOn)';
}


}

/// @nodoc
abstract mixin class _$ChequeClearRequestCopyWith<$Res> implements $ChequeClearRequestCopyWith<$Res> {
  factory _$ChequeClearRequestCopyWith(_ChequeClearRequest value, $Res Function(_ChequeClearRequest) _then) = __$ChequeClearRequestCopyWithImpl;
@override @useResult
$Res call({
 List<AllocationRequest>? allocations, String? bankReference, String? clearedOn
});




}
/// @nodoc
class __$ChequeClearRequestCopyWithImpl<$Res>
    implements _$ChequeClearRequestCopyWith<$Res> {
  __$ChequeClearRequestCopyWithImpl(this._self, this._then);

  final _ChequeClearRequest _self;
  final $Res Function(_ChequeClearRequest) _then;

/// Create a copy of ChequeClearRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocations = freezed,Object? bankReference = freezed,Object? clearedOn = freezed,}) {
  return _then(_ChequeClearRequest(
allocations: freezed == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationRequest>?,bankReference: freezed == bankReference ? _self.bankReference : bankReference // ignore: cast_nullable_to_non_nullable
as String?,clearedOn: freezed == clearedOn ? _self.clearedOn : clearedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
