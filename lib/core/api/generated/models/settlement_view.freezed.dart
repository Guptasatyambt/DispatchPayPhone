// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settlement_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettlementView {

 int? get allocatedAmount; List<AllocationView>? get allocations; String? get customerId; SettlementViewKind? get kind; String? get number; String? get paymentId; String? get receivedOn; SettlementViewStatus? get status;
/// Create a copy of SettlementView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettlementViewCopyWith<SettlementView> get copyWith => _$SettlementViewCopyWithImpl<SettlementView>(this as SettlementView, _$identity);

  /// Serializes this SettlementView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettlementView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&const DeepCollectionEquality().equals(other.allocations, allocations)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedAmount,const DeepCollectionEquality().hash(allocations),customerId,kind,number,paymentId,receivedOn,status);

@override
String toString() {
  return 'SettlementView(allocatedAmount: $allocatedAmount, allocations: $allocations, customerId: $customerId, kind: $kind, number: $number, paymentId: $paymentId, receivedOn: $receivedOn, status: $status)';
}


}

/// @nodoc
abstract mixin class $SettlementViewCopyWith<$Res>  {
  factory $SettlementViewCopyWith(SettlementView value, $Res Function(SettlementView) _then) = _$SettlementViewCopyWithImpl;
@useResult
$Res call({
 int? allocatedAmount, List<AllocationView>? allocations, String? customerId, SettlementViewKind? kind, String? number, String? paymentId, String? receivedOn, SettlementViewStatus? status
});




}
/// @nodoc
class _$SettlementViewCopyWithImpl<$Res>
    implements $SettlementViewCopyWith<$Res> {
  _$SettlementViewCopyWithImpl(this._self, this._then);

  final SettlementView _self;
  final $Res Function(SettlementView) _then;

/// Create a copy of SettlementView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatedAmount = freezed,Object? allocations = freezed,Object? customerId = freezed,Object? kind = freezed,Object? number = freezed,Object? paymentId = freezed,Object? receivedOn = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,allocations: freezed == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationView>?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SettlementViewKind?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SettlementViewStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [SettlementView].
extension SettlementViewPatterns on SettlementView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettlementView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettlementView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettlementView value)  $default,){
final _that = this;
switch (_that) {
case _SettlementView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettlementView value)?  $default,){
final _that = this;
switch (_that) {
case _SettlementView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? allocatedAmount,  List<AllocationView>? allocations,  String? customerId,  SettlementViewKind? kind,  String? number,  String? paymentId,  String? receivedOn,  SettlementViewStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettlementView() when $default != null:
return $default(_that.allocatedAmount,_that.allocations,_that.customerId,_that.kind,_that.number,_that.paymentId,_that.receivedOn,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? allocatedAmount,  List<AllocationView>? allocations,  String? customerId,  SettlementViewKind? kind,  String? number,  String? paymentId,  String? receivedOn,  SettlementViewStatus? status)  $default,) {final _that = this;
switch (_that) {
case _SettlementView():
return $default(_that.allocatedAmount,_that.allocations,_that.customerId,_that.kind,_that.number,_that.paymentId,_that.receivedOn,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? allocatedAmount,  List<AllocationView>? allocations,  String? customerId,  SettlementViewKind? kind,  String? number,  String? paymentId,  String? receivedOn,  SettlementViewStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _SettlementView() when $default != null:
return $default(_that.allocatedAmount,_that.allocations,_that.customerId,_that.kind,_that.number,_that.paymentId,_that.receivedOn,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettlementView implements SettlementView {
  const _SettlementView({this.allocatedAmount, final  List<AllocationView>? allocations, this.customerId, this.kind, this.number, this.paymentId, this.receivedOn, this.status}): _allocations = allocations;
  factory _SettlementView.fromJson(Map<String, dynamic> json) => _$SettlementViewFromJson(json);

@override final  int? allocatedAmount;
 final  List<AllocationView>? _allocations;
@override List<AllocationView>? get allocations {
  final value = _allocations;
  if (value == null) return null;
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? customerId;
@override final  SettlementViewKind? kind;
@override final  String? number;
@override final  String? paymentId;
@override final  String? receivedOn;
@override final  SettlementViewStatus? status;

/// Create a copy of SettlementView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettlementViewCopyWith<_SettlementView> get copyWith => __$SettlementViewCopyWithImpl<_SettlementView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettlementViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettlementView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&const DeepCollectionEquality().equals(other._allocations, _allocations)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedAmount,const DeepCollectionEquality().hash(_allocations),customerId,kind,number,paymentId,receivedOn,status);

@override
String toString() {
  return 'SettlementView(allocatedAmount: $allocatedAmount, allocations: $allocations, customerId: $customerId, kind: $kind, number: $number, paymentId: $paymentId, receivedOn: $receivedOn, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SettlementViewCopyWith<$Res> implements $SettlementViewCopyWith<$Res> {
  factory _$SettlementViewCopyWith(_SettlementView value, $Res Function(_SettlementView) _then) = __$SettlementViewCopyWithImpl;
@override @useResult
$Res call({
 int? allocatedAmount, List<AllocationView>? allocations, String? customerId, SettlementViewKind? kind, String? number, String? paymentId, String? receivedOn, SettlementViewStatus? status
});




}
/// @nodoc
class __$SettlementViewCopyWithImpl<$Res>
    implements _$SettlementViewCopyWith<$Res> {
  __$SettlementViewCopyWithImpl(this._self, this._then);

  final _SettlementView _self;
  final $Res Function(_SettlementView) _then;

/// Create a copy of SettlementView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatedAmount = freezed,Object? allocations = freezed,Object? customerId = freezed,Object? kind = freezed,Object? number = freezed,Object? paymentId = freezed,Object? receivedOn = freezed,Object? status = freezed,}) {
  return _then(_SettlementView(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,allocations: freezed == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationView>?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SettlementViewKind?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SettlementViewStatus?,
  ));
}


}

// dart format on
