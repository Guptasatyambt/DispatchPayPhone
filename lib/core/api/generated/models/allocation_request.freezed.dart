// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'allocation_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AllocationRequest {

 int? get amount; String? get invoiceId;
/// Create a copy of AllocationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllocationRequestCopyWith<AllocationRequest> get copyWith => _$AllocationRequestCopyWithImpl<AllocationRequest>(this as AllocationRequest, _$identity);

  /// Serializes this AllocationRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllocationRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,invoiceId);

@override
String toString() {
  return 'AllocationRequest(amount: $amount, invoiceId: $invoiceId)';
}


}

/// @nodoc
abstract mixin class $AllocationRequestCopyWith<$Res>  {
  factory $AllocationRequestCopyWith(AllocationRequest value, $Res Function(AllocationRequest) _then) = _$AllocationRequestCopyWithImpl;
@useResult
$Res call({
 int? amount, String? invoiceId
});




}
/// @nodoc
class _$AllocationRequestCopyWithImpl<$Res>
    implements $AllocationRequestCopyWith<$Res> {
  _$AllocationRequestCopyWithImpl(this._self, this._then);

  final AllocationRequest _self;
  final $Res Function(AllocationRequest) _then;

/// Create a copy of AllocationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? invoiceId = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AllocationRequest].
extension AllocationRequestPatterns on AllocationRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllocationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllocationRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllocationRequest value)  $default,){
final _that = this;
switch (_that) {
case _AllocationRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllocationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AllocationRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? invoiceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllocationRequest() when $default != null:
return $default(_that.amount,_that.invoiceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? invoiceId)  $default,) {final _that = this;
switch (_that) {
case _AllocationRequest():
return $default(_that.amount,_that.invoiceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? invoiceId)?  $default,) {final _that = this;
switch (_that) {
case _AllocationRequest() when $default != null:
return $default(_that.amount,_that.invoiceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllocationRequest implements AllocationRequest {
  const _AllocationRequest({this.amount, this.invoiceId});
  factory _AllocationRequest.fromJson(Map<String, dynamic> json) => _$AllocationRequestFromJson(json);

@override final  int? amount;
@override final  String? invoiceId;

/// Create a copy of AllocationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllocationRequestCopyWith<_AllocationRequest> get copyWith => __$AllocationRequestCopyWithImpl<_AllocationRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllocationRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllocationRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,invoiceId);

@override
String toString() {
  return 'AllocationRequest(amount: $amount, invoiceId: $invoiceId)';
}


}

/// @nodoc
abstract mixin class _$AllocationRequestCopyWith<$Res> implements $AllocationRequestCopyWith<$Res> {
  factory _$AllocationRequestCopyWith(_AllocationRequest value, $Res Function(_AllocationRequest) _then) = __$AllocationRequestCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? invoiceId
});




}
/// @nodoc
class __$AllocationRequestCopyWithImpl<$Res>
    implements _$AllocationRequestCopyWith<$Res> {
  __$AllocationRequestCopyWithImpl(this._self, this._then);

  final _AllocationRequest _self;
  final $Res Function(_AllocationRequest) _then;

/// Create a copy of AllocationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? invoiceId = freezed,}) {
  return _then(_AllocationRequest(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
