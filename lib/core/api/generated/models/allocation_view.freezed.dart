// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'allocation_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AllocationView {

 String? get allocatedOn; int? get amount; DateTime? get createdAt; String? get id; String? get invoiceId;/// <code>null</code> for an opening balance
 String? get invoiceNumber; DateTime? get reversedAt; String? get status;
/// Create a copy of AllocationView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllocationViewCopyWith<AllocationView> get copyWith => _$AllocationViewCopyWithImpl<AllocationView>(this as AllocationView, _$identity);

  /// Serializes this AllocationView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllocationView&&(identical(other.allocatedOn, allocatedOn) || other.allocatedOn == allocatedOn)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.reversedAt, reversedAt) || other.reversedAt == reversedAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedOn,amount,createdAt,id,invoiceId,invoiceNumber,reversedAt,status);

@override
String toString() {
  return 'AllocationView(allocatedOn: $allocatedOn, amount: $amount, createdAt: $createdAt, id: $id, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber, reversedAt: $reversedAt, status: $status)';
}


}

/// @nodoc
abstract mixin class $AllocationViewCopyWith<$Res>  {
  factory $AllocationViewCopyWith(AllocationView value, $Res Function(AllocationView) _then) = _$AllocationViewCopyWithImpl;
@useResult
$Res call({
 String? allocatedOn, int? amount, DateTime? createdAt, String? id, String? invoiceId, String? invoiceNumber, DateTime? reversedAt, String? status
});




}
/// @nodoc
class _$AllocationViewCopyWithImpl<$Res>
    implements $AllocationViewCopyWith<$Res> {
  _$AllocationViewCopyWithImpl(this._self, this._then);

  final AllocationView _self;
  final $Res Function(AllocationView) _then;

/// Create a copy of AllocationView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatedOn = freezed,Object? amount = freezed,Object? createdAt = freezed,Object? id = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,Object? reversedAt = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
allocatedOn: freezed == allocatedOn ? _self.allocatedOn : allocatedOn // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,reversedAt: freezed == reversedAt ? _self.reversedAt : reversedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AllocationView].
extension AllocationViewPatterns on AllocationView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllocationView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllocationView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllocationView value)  $default,){
final _that = this;
switch (_that) {
case _AllocationView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllocationView value)?  $default,){
final _that = this;
switch (_that) {
case _AllocationView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? allocatedOn,  int? amount,  DateTime? createdAt,  String? id,  String? invoiceId,  String? invoiceNumber,  DateTime? reversedAt,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllocationView() when $default != null:
return $default(_that.allocatedOn,_that.amount,_that.createdAt,_that.id,_that.invoiceId,_that.invoiceNumber,_that.reversedAt,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? allocatedOn,  int? amount,  DateTime? createdAt,  String? id,  String? invoiceId,  String? invoiceNumber,  DateTime? reversedAt,  String? status)  $default,) {final _that = this;
switch (_that) {
case _AllocationView():
return $default(_that.allocatedOn,_that.amount,_that.createdAt,_that.id,_that.invoiceId,_that.invoiceNumber,_that.reversedAt,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? allocatedOn,  int? amount,  DateTime? createdAt,  String? id,  String? invoiceId,  String? invoiceNumber,  DateTime? reversedAt,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _AllocationView() when $default != null:
return $default(_that.allocatedOn,_that.amount,_that.createdAt,_that.id,_that.invoiceId,_that.invoiceNumber,_that.reversedAt,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllocationView implements AllocationView {
  const _AllocationView({this.allocatedOn, this.amount, this.createdAt, this.id, this.invoiceId, this.invoiceNumber, this.reversedAt, this.status});
  factory _AllocationView.fromJson(Map<String, dynamic> json) => _$AllocationViewFromJson(json);

@override final  String? allocatedOn;
@override final  int? amount;
@override final  DateTime? createdAt;
@override final  String? id;
@override final  String? invoiceId;
/// <code>null</code> for an opening balance
@override final  String? invoiceNumber;
@override final  DateTime? reversedAt;
@override final  String? status;

/// Create a copy of AllocationView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllocationViewCopyWith<_AllocationView> get copyWith => __$AllocationViewCopyWithImpl<_AllocationView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllocationViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllocationView&&(identical(other.allocatedOn, allocatedOn) || other.allocatedOn == allocatedOn)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.reversedAt, reversedAt) || other.reversedAt == reversedAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedOn,amount,createdAt,id,invoiceId,invoiceNumber,reversedAt,status);

@override
String toString() {
  return 'AllocationView(allocatedOn: $allocatedOn, amount: $amount, createdAt: $createdAt, id: $id, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber, reversedAt: $reversedAt, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AllocationViewCopyWith<$Res> implements $AllocationViewCopyWith<$Res> {
  factory _$AllocationViewCopyWith(_AllocationView value, $Res Function(_AllocationView) _then) = __$AllocationViewCopyWithImpl;
@override @useResult
$Res call({
 String? allocatedOn, int? amount, DateTime? createdAt, String? id, String? invoiceId, String? invoiceNumber, DateTime? reversedAt, String? status
});




}
/// @nodoc
class __$AllocationViewCopyWithImpl<$Res>
    implements _$AllocationViewCopyWith<$Res> {
  __$AllocationViewCopyWithImpl(this._self, this._then);

  final _AllocationView _self;
  final $Res Function(_AllocationView) _then;

/// Create a copy of AllocationView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatedOn = freezed,Object? amount = freezed,Object? createdAt = freezed,Object? id = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,Object? reversedAt = freezed,Object? status = freezed,}) {
  return _then(_AllocationView(
allocatedOn: freezed == allocatedOn ? _self.allocatedOn : allocatedOn // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,reversedAt: freezed == reversedAt ? _self.reversedAt : reversedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
