// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_account_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BankAccountRequest {

/// the last 4 digits of the account number; the full number is never stored
 String? get accountLast4; String? get bankName; String? get name;
/// Create a copy of BankAccountRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankAccountRequestCopyWith<BankAccountRequest> get copyWith => _$BankAccountRequestCopyWithImpl<BankAccountRequest>(this as BankAccountRequest, _$identity);

  /// Serializes this BankAccountRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankAccountRequest&&(identical(other.accountLast4, accountLast4) || other.accountLast4 == accountLast4)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountLast4,bankName,name);

@override
String toString() {
  return 'BankAccountRequest(accountLast4: $accountLast4, bankName: $bankName, name: $name)';
}


}

/// @nodoc
abstract mixin class $BankAccountRequestCopyWith<$Res>  {
  factory $BankAccountRequestCopyWith(BankAccountRequest value, $Res Function(BankAccountRequest) _then) = _$BankAccountRequestCopyWithImpl;
@useResult
$Res call({
 String? accountLast4, String? bankName, String? name
});




}
/// @nodoc
class _$BankAccountRequestCopyWithImpl<$Res>
    implements $BankAccountRequestCopyWith<$Res> {
  _$BankAccountRequestCopyWithImpl(this._self, this._then);

  final BankAccountRequest _self;
  final $Res Function(BankAccountRequest) _then;

/// Create a copy of BankAccountRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountLast4 = freezed,Object? bankName = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
accountLast4: freezed == accountLast4 ? _self.accountLast4 : accountLast4 // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankAccountRequest].
extension BankAccountRequestPatterns on BankAccountRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankAccountRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankAccountRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankAccountRequest value)  $default,){
final _that = this;
switch (_that) {
case _BankAccountRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankAccountRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BankAccountRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? accountLast4,  String? bankName,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankAccountRequest() when $default != null:
return $default(_that.accountLast4,_that.bankName,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? accountLast4,  String? bankName,  String? name)  $default,) {final _that = this;
switch (_that) {
case _BankAccountRequest():
return $default(_that.accountLast4,_that.bankName,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? accountLast4,  String? bankName,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _BankAccountRequest() when $default != null:
return $default(_that.accountLast4,_that.bankName,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BankAccountRequest implements BankAccountRequest {
  const _BankAccountRequest({this.accountLast4, this.bankName, this.name});
  factory _BankAccountRequest.fromJson(Map<String, dynamic> json) => _$BankAccountRequestFromJson(json);

/// the last 4 digits of the account number; the full number is never stored
@override final  String? accountLast4;
@override final  String? bankName;
@override final  String? name;

/// Create a copy of BankAccountRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankAccountRequestCopyWith<_BankAccountRequest> get copyWith => __$BankAccountRequestCopyWithImpl<_BankAccountRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankAccountRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankAccountRequest&&(identical(other.accountLast4, accountLast4) || other.accountLast4 == accountLast4)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountLast4,bankName,name);

@override
String toString() {
  return 'BankAccountRequest(accountLast4: $accountLast4, bankName: $bankName, name: $name)';
}


}

/// @nodoc
abstract mixin class _$BankAccountRequestCopyWith<$Res> implements $BankAccountRequestCopyWith<$Res> {
  factory _$BankAccountRequestCopyWith(_BankAccountRequest value, $Res Function(_BankAccountRequest) _then) = __$BankAccountRequestCopyWithImpl;
@override @useResult
$Res call({
 String? accountLast4, String? bankName, String? name
});




}
/// @nodoc
class __$BankAccountRequestCopyWithImpl<$Res>
    implements _$BankAccountRequestCopyWith<$Res> {
  __$BankAccountRequestCopyWithImpl(this._self, this._then);

  final _BankAccountRequest _self;
  final $Res Function(_BankAccountRequest) _then;

/// Create a copy of BankAccountRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountLast4 = freezed,Object? bankName = freezed,Object? name = freezed,}) {
  return _then(_BankAccountRequest(
accountLast4: freezed == accountLast4 ? _self.accountLast4 : accountLast4 // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
