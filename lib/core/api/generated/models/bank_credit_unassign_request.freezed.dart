// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_credit_unassign_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BankCreditUnassignRequest {

 String? get reason;
/// Create a copy of BankCreditUnassignRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankCreditUnassignRequestCopyWith<BankCreditUnassignRequest> get copyWith => _$BankCreditUnassignRequestCopyWithImpl<BankCreditUnassignRequest>(this as BankCreditUnassignRequest, _$identity);

  /// Serializes this BankCreditUnassignRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankCreditUnassignRequest&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'BankCreditUnassignRequest(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $BankCreditUnassignRequestCopyWith<$Res>  {
  factory $BankCreditUnassignRequestCopyWith(BankCreditUnassignRequest value, $Res Function(BankCreditUnassignRequest) _then) = _$BankCreditUnassignRequestCopyWithImpl;
@useResult
$Res call({
 String? reason
});




}
/// @nodoc
class _$BankCreditUnassignRequestCopyWithImpl<$Res>
    implements $BankCreditUnassignRequestCopyWith<$Res> {
  _$BankCreditUnassignRequestCopyWithImpl(this._self, this._then);

  final BankCreditUnassignRequest _self;
  final $Res Function(BankCreditUnassignRequest) _then;

/// Create a copy of BankCreditUnassignRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = freezed,}) {
  return _then(_self.copyWith(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankCreditUnassignRequest].
extension BankCreditUnassignRequestPatterns on BankCreditUnassignRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankCreditUnassignRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankCreditUnassignRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankCreditUnassignRequest value)  $default,){
final _that = this;
switch (_that) {
case _BankCreditUnassignRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankCreditUnassignRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BankCreditUnassignRequest() when $default != null:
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
case _BankCreditUnassignRequest() when $default != null:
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
case _BankCreditUnassignRequest():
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
case _BankCreditUnassignRequest() when $default != null:
return $default(_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BankCreditUnassignRequest implements BankCreditUnassignRequest {
  const _BankCreditUnassignRequest({this.reason});
  factory _BankCreditUnassignRequest.fromJson(Map<String, dynamic> json) => _$BankCreditUnassignRequestFromJson(json);

@override final  String? reason;

/// Create a copy of BankCreditUnassignRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankCreditUnassignRequestCopyWith<_BankCreditUnassignRequest> get copyWith => __$BankCreditUnassignRequestCopyWithImpl<_BankCreditUnassignRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankCreditUnassignRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankCreditUnassignRequest&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'BankCreditUnassignRequest(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$BankCreditUnassignRequestCopyWith<$Res> implements $BankCreditUnassignRequestCopyWith<$Res> {
  factory _$BankCreditUnassignRequestCopyWith(_BankCreditUnassignRequest value, $Res Function(_BankCreditUnassignRequest) _then) = __$BankCreditUnassignRequestCopyWithImpl;
@override @useResult
$Res call({
 String? reason
});




}
/// @nodoc
class __$BankCreditUnassignRequestCopyWithImpl<$Res>
    implements _$BankCreditUnassignRequestCopyWith<$Res> {
  __$BankCreditUnassignRequestCopyWithImpl(this._self, this._then);

  final _BankCreditUnassignRequest _self;
  final $Res Function(_BankCreditUnassignRequest) _then;

/// Create a copy of BankCreditUnassignRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = freezed,}) {
  return _then(_BankCreditUnassignRequest(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
