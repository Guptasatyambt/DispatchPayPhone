// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settled_payment_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettledPaymentView {

 int? get allocatedAmount; String? get customerId; String? get id; SettledPaymentViewKind? get kind; String? get number; String? get receivedOn; SettledPaymentViewStatus? get status;
/// Create a copy of SettledPaymentView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettledPaymentViewCopyWith<SettledPaymentView> get copyWith => _$SettledPaymentViewCopyWithImpl<SettledPaymentView>(this as SettledPaymentView, _$identity);

  /// Serializes this SettledPaymentView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettledPaymentView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedAmount,customerId,id,kind,number,receivedOn,status);

@override
String toString() {
  return 'SettledPaymentView(allocatedAmount: $allocatedAmount, customerId: $customerId, id: $id, kind: $kind, number: $number, receivedOn: $receivedOn, status: $status)';
}


}

/// @nodoc
abstract mixin class $SettledPaymentViewCopyWith<$Res>  {
  factory $SettledPaymentViewCopyWith(SettledPaymentView value, $Res Function(SettledPaymentView) _then) = _$SettledPaymentViewCopyWithImpl;
@useResult
$Res call({
 int? allocatedAmount, String? customerId, String? id, SettledPaymentViewKind? kind, String? number, String? receivedOn, SettledPaymentViewStatus? status
});




}
/// @nodoc
class _$SettledPaymentViewCopyWithImpl<$Res>
    implements $SettledPaymentViewCopyWith<$Res> {
  _$SettledPaymentViewCopyWithImpl(this._self, this._then);

  final SettledPaymentView _self;
  final $Res Function(SettledPaymentView) _then;

/// Create a copy of SettledPaymentView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatedAmount = freezed,Object? customerId = freezed,Object? id = freezed,Object? kind = freezed,Object? number = freezed,Object? receivedOn = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SettledPaymentViewKind?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SettledPaymentViewStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [SettledPaymentView].
extension SettledPaymentViewPatterns on SettledPaymentView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettledPaymentView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettledPaymentView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettledPaymentView value)  $default,){
final _that = this;
switch (_that) {
case _SettledPaymentView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettledPaymentView value)?  $default,){
final _that = this;
switch (_that) {
case _SettledPaymentView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? allocatedAmount,  String? customerId,  String? id,  SettledPaymentViewKind? kind,  String? number,  String? receivedOn,  SettledPaymentViewStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettledPaymentView() when $default != null:
return $default(_that.allocatedAmount,_that.customerId,_that.id,_that.kind,_that.number,_that.receivedOn,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? allocatedAmount,  String? customerId,  String? id,  SettledPaymentViewKind? kind,  String? number,  String? receivedOn,  SettledPaymentViewStatus? status)  $default,) {final _that = this;
switch (_that) {
case _SettledPaymentView():
return $default(_that.allocatedAmount,_that.customerId,_that.id,_that.kind,_that.number,_that.receivedOn,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? allocatedAmount,  String? customerId,  String? id,  SettledPaymentViewKind? kind,  String? number,  String? receivedOn,  SettledPaymentViewStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _SettledPaymentView() when $default != null:
return $default(_that.allocatedAmount,_that.customerId,_that.id,_that.kind,_that.number,_that.receivedOn,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettledPaymentView implements SettledPaymentView {
  const _SettledPaymentView({this.allocatedAmount, this.customerId, this.id, this.kind, this.number, this.receivedOn, this.status});
  factory _SettledPaymentView.fromJson(Map<String, dynamic> json) => _$SettledPaymentViewFromJson(json);

@override final  int? allocatedAmount;
@override final  String? customerId;
@override final  String? id;
@override final  SettledPaymentViewKind? kind;
@override final  String? number;
@override final  String? receivedOn;
@override final  SettledPaymentViewStatus? status;

/// Create a copy of SettledPaymentView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettledPaymentViewCopyWith<_SettledPaymentView> get copyWith => __$SettledPaymentViewCopyWithImpl<_SettledPaymentView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettledPaymentViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettledPaymentView&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedOn, receivedOn) || other.receivedOn == receivedOn)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedAmount,customerId,id,kind,number,receivedOn,status);

@override
String toString() {
  return 'SettledPaymentView(allocatedAmount: $allocatedAmount, customerId: $customerId, id: $id, kind: $kind, number: $number, receivedOn: $receivedOn, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SettledPaymentViewCopyWith<$Res> implements $SettledPaymentViewCopyWith<$Res> {
  factory _$SettledPaymentViewCopyWith(_SettledPaymentView value, $Res Function(_SettledPaymentView) _then) = __$SettledPaymentViewCopyWithImpl;
@override @useResult
$Res call({
 int? allocatedAmount, String? customerId, String? id, SettledPaymentViewKind? kind, String? number, String? receivedOn, SettledPaymentViewStatus? status
});




}
/// @nodoc
class __$SettledPaymentViewCopyWithImpl<$Res>
    implements _$SettledPaymentViewCopyWith<$Res> {
  __$SettledPaymentViewCopyWithImpl(this._self, this._then);

  final _SettledPaymentView _self;
  final $Res Function(_SettledPaymentView) _then;

/// Create a copy of SettledPaymentView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatedAmount = freezed,Object? customerId = freezed,Object? id = freezed,Object? kind = freezed,Object? number = freezed,Object? receivedOn = freezed,Object? status = freezed,}) {
  return _then(_SettledPaymentView(
allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SettledPaymentViewKind?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedOn: freezed == receivedOn ? _self.receivedOn : receivedOn // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SettledPaymentViewStatus?,
  ));
}


}

// dart format on
