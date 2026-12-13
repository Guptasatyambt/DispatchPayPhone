// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_credit_confirm_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BankCreditConfirmRequest {

 String? get note;
/// Create a copy of BankCreditConfirmRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankCreditConfirmRequestCopyWith<BankCreditConfirmRequest> get copyWith => _$BankCreditConfirmRequestCopyWithImpl<BankCreditConfirmRequest>(this as BankCreditConfirmRequest, _$identity);

  /// Serializes this BankCreditConfirmRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankCreditConfirmRequest&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,note);

@override
String toString() {
  return 'BankCreditConfirmRequest(note: $note)';
}


}

/// @nodoc
abstract mixin class $BankCreditConfirmRequestCopyWith<$Res>  {
  factory $BankCreditConfirmRequestCopyWith(BankCreditConfirmRequest value, $Res Function(BankCreditConfirmRequest) _then) = _$BankCreditConfirmRequestCopyWithImpl;
@useResult
$Res call({
 String? note
});




}
/// @nodoc
class _$BankCreditConfirmRequestCopyWithImpl<$Res>
    implements $BankCreditConfirmRequestCopyWith<$Res> {
  _$BankCreditConfirmRequestCopyWithImpl(this._self, this._then);

  final BankCreditConfirmRequest _self;
  final $Res Function(BankCreditConfirmRequest) _then;

/// Create a copy of BankCreditConfirmRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? note = freezed,}) {
  return _then(_self.copyWith(
note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankCreditConfirmRequest].
extension BankCreditConfirmRequestPatterns on BankCreditConfirmRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankCreditConfirmRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankCreditConfirmRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankCreditConfirmRequest value)  $default,){
final _that = this;
switch (_that) {
case _BankCreditConfirmRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankCreditConfirmRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BankCreditConfirmRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankCreditConfirmRequest() when $default != null:
return $default(_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? note)  $default,) {final _that = this;
switch (_that) {
case _BankCreditConfirmRequest():
return $default(_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? note)?  $default,) {final _that = this;
switch (_that) {
case _BankCreditConfirmRequest() when $default != null:
return $default(_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BankCreditConfirmRequest implements BankCreditConfirmRequest {
  const _BankCreditConfirmRequest({this.note});
  factory _BankCreditConfirmRequest.fromJson(Map<String, dynamic> json) => _$BankCreditConfirmRequestFromJson(json);

@override final  String? note;

/// Create a copy of BankCreditConfirmRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankCreditConfirmRequestCopyWith<_BankCreditConfirmRequest> get copyWith => __$BankCreditConfirmRequestCopyWithImpl<_BankCreditConfirmRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankCreditConfirmRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankCreditConfirmRequest&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,note);

@override
String toString() {
  return 'BankCreditConfirmRequest(note: $note)';
}


}

/// @nodoc
abstract mixin class _$BankCreditConfirmRequestCopyWith<$Res> implements $BankCreditConfirmRequestCopyWith<$Res> {
  factory _$BankCreditConfirmRequestCopyWith(_BankCreditConfirmRequest value, $Res Function(_BankCreditConfirmRequest) _then) = __$BankCreditConfirmRequestCopyWithImpl;
@override @useResult
$Res call({
 String? note
});




}
/// @nodoc
class __$BankCreditConfirmRequestCopyWithImpl<$Res>
    implements _$BankCreditConfirmRequestCopyWith<$Res> {
  __$BankCreditConfirmRequestCopyWithImpl(this._self, this._then);

  final _BankCreditConfirmRequest _self;
  final $Res Function(_BankCreditConfirmRequest) _then;

/// Create a copy of BankCreditConfirmRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? note = freezed,}) {
  return _then(_BankCreditConfirmRequest(
note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
