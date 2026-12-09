// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_customer_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateCustomerRequest {

 String get name;/// unique within the business, ignoring case; stored lower-case
 String get username; String? get address; String? get contactPerson;/// in paise
 int? get creditLimit;/// the customer's previous balance, if any; needs <code>INVOICE_MANAGE</code>
 CustomerOpeningBalanceRequest? get openingBalance;/// days allowed for payment, 0 for cash
 int? get paymentTermsDays; String? get phone;
/// Create a copy of CreateCustomerRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateCustomerRequestCopyWith<CreateCustomerRequest> get copyWith => _$CreateCustomerRequestCopyWithImpl<CreateCustomerRequest>(this as CreateCustomerRequest, _$identity);

  /// Serializes this CreateCustomerRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCustomerRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.address, address) || other.address == address)&&(identical(other.contactPerson, contactPerson) || other.contactPerson == contactPerson)&&(identical(other.creditLimit, creditLimit) || other.creditLimit == creditLimit)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&(identical(other.paymentTermsDays, paymentTermsDays) || other.paymentTermsDays == paymentTermsDays)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,username,address,contactPerson,creditLimit,openingBalance,paymentTermsDays,phone);

@override
String toString() {
  return 'CreateCustomerRequest(name: $name, username: $username, address: $address, contactPerson: $contactPerson, creditLimit: $creditLimit, openingBalance: $openingBalance, paymentTermsDays: $paymentTermsDays, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $CreateCustomerRequestCopyWith<$Res>  {
  factory $CreateCustomerRequestCopyWith(CreateCustomerRequest value, $Res Function(CreateCustomerRequest) _then) = _$CreateCustomerRequestCopyWithImpl;
@useResult
$Res call({
 String name, String username, String? address, String? contactPerson, int? creditLimit, CustomerOpeningBalanceRequest? openingBalance, int? paymentTermsDays, String? phone
});


$CustomerOpeningBalanceRequestCopyWith<$Res>? get openingBalance;

}
/// @nodoc
class _$CreateCustomerRequestCopyWithImpl<$Res>
    implements $CreateCustomerRequestCopyWith<$Res> {
  _$CreateCustomerRequestCopyWithImpl(this._self, this._then);

  final CreateCustomerRequest _self;
  final $Res Function(CreateCustomerRequest) _then;

/// Create a copy of CreateCustomerRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? username = null,Object? address = freezed,Object? contactPerson = freezed,Object? creditLimit = freezed,Object? openingBalance = freezed,Object? paymentTermsDays = freezed,Object? phone = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,contactPerson: freezed == contactPerson ? _self.contactPerson : contactPerson // ignore: cast_nullable_to_non_nullable
as String?,creditLimit: freezed == creditLimit ? _self.creditLimit : creditLimit // ignore: cast_nullable_to_non_nullable
as int?,openingBalance: freezed == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as CustomerOpeningBalanceRequest?,paymentTermsDays: freezed == paymentTermsDays ? _self.paymentTermsDays : paymentTermsDays // ignore: cast_nullable_to_non_nullable
as int?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CreateCustomerRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerOpeningBalanceRequestCopyWith<$Res>? get openingBalance {
    if (_self.openingBalance == null) {
    return null;
  }

  return $CustomerOpeningBalanceRequestCopyWith<$Res>(_self.openingBalance!, (value) {
    return _then(_self.copyWith(openingBalance: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateCustomerRequest].
extension CreateCustomerRequestPatterns on CreateCustomerRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateCustomerRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateCustomerRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateCustomerRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateCustomerRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateCustomerRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateCustomerRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String username,  String? address,  String? contactPerson,  int? creditLimit,  CustomerOpeningBalanceRequest? openingBalance,  int? paymentTermsDays,  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateCustomerRequest() when $default != null:
return $default(_that.name,_that.username,_that.address,_that.contactPerson,_that.creditLimit,_that.openingBalance,_that.paymentTermsDays,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String username,  String? address,  String? contactPerson,  int? creditLimit,  CustomerOpeningBalanceRequest? openingBalance,  int? paymentTermsDays,  String? phone)  $default,) {final _that = this;
switch (_that) {
case _CreateCustomerRequest():
return $default(_that.name,_that.username,_that.address,_that.contactPerson,_that.creditLimit,_that.openingBalance,_that.paymentTermsDays,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String username,  String? address,  String? contactPerson,  int? creditLimit,  CustomerOpeningBalanceRequest? openingBalance,  int? paymentTermsDays,  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _CreateCustomerRequest() when $default != null:
return $default(_that.name,_that.username,_that.address,_that.contactPerson,_that.creditLimit,_that.openingBalance,_that.paymentTermsDays,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateCustomerRequest implements CreateCustomerRequest {
  const _CreateCustomerRequest({required this.name, required this.username, this.address, this.contactPerson, this.creditLimit, this.openingBalance, this.paymentTermsDays, this.phone});
  factory _CreateCustomerRequest.fromJson(Map<String, dynamic> json) => _$CreateCustomerRequestFromJson(json);

@override final  String name;
/// unique within the business, ignoring case; stored lower-case
@override final  String username;
@override final  String? address;
@override final  String? contactPerson;
/// in paise
@override final  int? creditLimit;
/// the customer's previous balance, if any; needs <code>INVOICE_MANAGE</code>
@override final  CustomerOpeningBalanceRequest? openingBalance;
/// days allowed for payment, 0 for cash
@override final  int? paymentTermsDays;
@override final  String? phone;

/// Create a copy of CreateCustomerRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCustomerRequestCopyWith<_CreateCustomerRequest> get copyWith => __$CreateCustomerRequestCopyWithImpl<_CreateCustomerRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateCustomerRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateCustomerRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.address, address) || other.address == address)&&(identical(other.contactPerson, contactPerson) || other.contactPerson == contactPerson)&&(identical(other.creditLimit, creditLimit) || other.creditLimit == creditLimit)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&(identical(other.paymentTermsDays, paymentTermsDays) || other.paymentTermsDays == paymentTermsDays)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,username,address,contactPerson,creditLimit,openingBalance,paymentTermsDays,phone);

@override
String toString() {
  return 'CreateCustomerRequest(name: $name, username: $username, address: $address, contactPerson: $contactPerson, creditLimit: $creditLimit, openingBalance: $openingBalance, paymentTermsDays: $paymentTermsDays, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$CreateCustomerRequestCopyWith<$Res> implements $CreateCustomerRequestCopyWith<$Res> {
  factory _$CreateCustomerRequestCopyWith(_CreateCustomerRequest value, $Res Function(_CreateCustomerRequest) _then) = __$CreateCustomerRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, String username, String? address, String? contactPerson, int? creditLimit, CustomerOpeningBalanceRequest? openingBalance, int? paymentTermsDays, String? phone
});


@override $CustomerOpeningBalanceRequestCopyWith<$Res>? get openingBalance;

}
/// @nodoc
class __$CreateCustomerRequestCopyWithImpl<$Res>
    implements _$CreateCustomerRequestCopyWith<$Res> {
  __$CreateCustomerRequestCopyWithImpl(this._self, this._then);

  final _CreateCustomerRequest _self;
  final $Res Function(_CreateCustomerRequest) _then;

/// Create a copy of CreateCustomerRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? username = null,Object? address = freezed,Object? contactPerson = freezed,Object? creditLimit = freezed,Object? openingBalance = freezed,Object? paymentTermsDays = freezed,Object? phone = freezed,}) {
  return _then(_CreateCustomerRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,contactPerson: freezed == contactPerson ? _self.contactPerson : contactPerson // ignore: cast_nullable_to_non_nullable
as String?,creditLimit: freezed == creditLimit ? _self.creditLimit : creditLimit // ignore: cast_nullable_to_non_nullable
as int?,openingBalance: freezed == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as CustomerOpeningBalanceRequest?,paymentTermsDays: freezed == paymentTermsDays ? _self.paymentTermsDays : paymentTermsDays // ignore: cast_nullable_to_non_nullable
as int?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CreateCustomerRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerOpeningBalanceRequestCopyWith<$Res>? get openingBalance {
    if (_self.openingBalance == null) {
    return null;
  }

  return $CustomerOpeningBalanceRequestCopyWith<$Res>(_self.openingBalance!, (value) {
    return _then(_self.copyWith(openingBalance: value));
  });
}
}

// dart format on
