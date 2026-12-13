// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_receipt_reverse_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashReceiptReverseRequest {

 String? get reason;
/// Create a copy of CashReceiptReverseRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CashReceiptReverseRequestCopyWith<CashReceiptReverseRequest> get copyWith => _$CashReceiptReverseRequestCopyWithImpl<CashReceiptReverseRequest>(this as CashReceiptReverseRequest, _$identity);

  /// Serializes this CashReceiptReverseRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CashReceiptReverseRequest&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'CashReceiptReverseRequest(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $CashReceiptReverseRequestCopyWith<$Res>  {
  factory $CashReceiptReverseRequestCopyWith(CashReceiptReverseRequest value, $Res Function(CashReceiptReverseRequest) _then) = _$CashReceiptReverseRequestCopyWithImpl;
@useResult
$Res call({
 String? reason
});




}
/// @nodoc
class _$CashReceiptReverseRequestCopyWithImpl<$Res>
    implements $CashReceiptReverseRequestCopyWith<$Res> {
  _$CashReceiptReverseRequestCopyWithImpl(this._self, this._then);

  final CashReceiptReverseRequest _self;
  final $Res Function(CashReceiptReverseRequest) _then;

/// Create a copy of CashReceiptReverseRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = freezed,}) {
  return _then(_self.copyWith(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CashReceiptReverseRequest].
extension CashReceiptReverseRequestPatterns on CashReceiptReverseRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CashReceiptReverseRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CashReceiptReverseRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CashReceiptReverseRequest value)  $default,){
final _that = this;
switch (_that) {
case _CashReceiptReverseRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CashReceiptReverseRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CashReceiptReverseRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CashReceiptReverseRequest() when $default != null:
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? reason)  $default,) {final _that = this;
switch (_that) {
case _CashReceiptReverseRequest():
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? reason)?  $default,) {final _that = this;
switch (_that) {
case _CashReceiptReverseRequest() when $default != null:
return $default(_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CashReceiptReverseRequest implements CashReceiptReverseRequest {
  const _CashReceiptReverseRequest({this.reason});
  factory _CashReceiptReverseRequest.fromJson(Map<String, dynamic> json) => _$CashReceiptReverseRequestFromJson(json);

@override final  String? reason;

/// Create a copy of CashReceiptReverseRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CashReceiptReverseRequestCopyWith<_CashReceiptReverseRequest> get copyWith => __$CashReceiptReverseRequestCopyWithImpl<_CashReceiptReverseRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CashReceiptReverseRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CashReceiptReverseRequest&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'CashReceiptReverseRequest(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$CashReceiptReverseRequestCopyWith<$Res> implements $CashReceiptReverseRequestCopyWith<$Res> {
  factory _$CashReceiptReverseRequestCopyWith(_CashReceiptReverseRequest value, $Res Function(_CashReceiptReverseRequest) _then) = __$CashReceiptReverseRequestCopyWithImpl;
@override @useResult
$Res call({
 String? reason
});




}
/// @nodoc
class __$CashReceiptReverseRequestCopyWithImpl<$Res>
    implements _$CashReceiptReverseRequestCopyWith<$Res> {
  __$CashReceiptReverseRequestCopyWithImpl(this._self, this._then);

  final _CashReceiptReverseRequest _self;
  final $Res Function(_CashReceiptReverseRequest) _then;

/// Create a copy of CashReceiptReverseRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = freezed,}) {
  return _then(_CashReceiptReverseRequest(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
