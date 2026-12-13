// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cheque_return_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChequeReturnRequest {

 String? get reason;/// the date the bank returned it; today when omitted
 String? get returnedOn;
/// Create a copy of ChequeReturnRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChequeReturnRequestCopyWith<ChequeReturnRequest> get copyWith => _$ChequeReturnRequestCopyWithImpl<ChequeReturnRequest>(this as ChequeReturnRequest, _$identity);

  /// Serializes this ChequeReturnRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChequeReturnRequest&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.returnedOn, returnedOn) || other.returnedOn == returnedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason,returnedOn);

@override
String toString() {
  return 'ChequeReturnRequest(reason: $reason, returnedOn: $returnedOn)';
}


}

/// @nodoc
abstract mixin class $ChequeReturnRequestCopyWith<$Res>  {
  factory $ChequeReturnRequestCopyWith(ChequeReturnRequest value, $Res Function(ChequeReturnRequest) _then) = _$ChequeReturnRequestCopyWithImpl;
@useResult
$Res call({
 String? reason, String? returnedOn
});




}
/// @nodoc
class _$ChequeReturnRequestCopyWithImpl<$Res>
    implements $ChequeReturnRequestCopyWith<$Res> {
  _$ChequeReturnRequestCopyWithImpl(this._self, this._then);

  final ChequeReturnRequest _self;
  final $Res Function(ChequeReturnRequest) _then;

/// Create a copy of ChequeReturnRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = freezed,Object? returnedOn = freezed,}) {
  return _then(_self.copyWith(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,returnedOn: freezed == returnedOn ? _self.returnedOn : returnedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChequeReturnRequest].
extension ChequeReturnRequestPatterns on ChequeReturnRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChequeReturnRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChequeReturnRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChequeReturnRequest value)  $default,){
final _that = this;
switch (_that) {
case _ChequeReturnRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChequeReturnRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ChequeReturnRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? reason,  String? returnedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChequeReturnRequest() when $default != null:
return $default(_that.reason,_that.returnedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? reason,  String? returnedOn)  $default,) {final _that = this;
switch (_that) {
case _ChequeReturnRequest():
return $default(_that.reason,_that.returnedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? reason,  String? returnedOn)?  $default,) {final _that = this;
switch (_that) {
case _ChequeReturnRequest() when $default != null:
return $default(_that.reason,_that.returnedOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChequeReturnRequest implements ChequeReturnRequest {
  const _ChequeReturnRequest({this.reason, this.returnedOn});
  factory _ChequeReturnRequest.fromJson(Map<String, dynamic> json) => _$ChequeReturnRequestFromJson(json);

@override final  String? reason;
/// the date the bank returned it; today when omitted
@override final  String? returnedOn;

/// Create a copy of ChequeReturnRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChequeReturnRequestCopyWith<_ChequeReturnRequest> get copyWith => __$ChequeReturnRequestCopyWithImpl<_ChequeReturnRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChequeReturnRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChequeReturnRequest&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.returnedOn, returnedOn) || other.returnedOn == returnedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason,returnedOn);

@override
String toString() {
  return 'ChequeReturnRequest(reason: $reason, returnedOn: $returnedOn)';
}


}

/// @nodoc
abstract mixin class _$ChequeReturnRequestCopyWith<$Res> implements $ChequeReturnRequestCopyWith<$Res> {
  factory _$ChequeReturnRequestCopyWith(_ChequeReturnRequest value, $Res Function(_ChequeReturnRequest) _then) = __$ChequeReturnRequestCopyWithImpl;
@override @useResult
$Res call({
 String? reason, String? returnedOn
});




}
/// @nodoc
class __$ChequeReturnRequestCopyWithImpl<$Res>
    implements _$ChequeReturnRequestCopyWith<$Res> {
  __$ChequeReturnRequestCopyWithImpl(this._self, this._then);

  final _ChequeReturnRequest _self;
  final $Res Function(_ChequeReturnRequest) _then;

/// Create a copy of ChequeReturnRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = freezed,Object? returnedOn = freezed,}) {
  return _then(_ChequeReturnRequest(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,returnedOn: freezed == returnedOn ? _self.returnedOn : returnedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
