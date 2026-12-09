// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerDetail {

 String? get address; List<CustomerAliasView>? get aliases; String? get contactPerson; DateTime? get createdAt; String? get createdByMembershipId;/// <code>null</code> unless the caller holds {@link Permission#CUSTOMER_RECEIVABLES_READ Permission#CUSTOMER_RECEIVABLES_READ}
 Credit? get credit; String? get id; String? get name;/// what the customer owed when added; <code>null</code> without one or without that.
///                        permission.
 OpeningBalance? get openingBalance; String? get phone; DateTime? get updatedAt; String? get updatedByMembershipId; String? get username; int? get version;
/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerDetailCopyWith<CustomerDetail> get copyWith => _$CustomerDetailCopyWithImpl<CustomerDetail>(this as CustomerDetail, _$identity);

  /// Serializes this CustomerDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerDetail&&(identical(other.address, address) || other.address == address)&&const DeepCollectionEquality().equals(other.aliases, aliases)&&(identical(other.contactPerson, contactPerson) || other.contactPerson == contactPerson)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedByMembershipId, updatedByMembershipId) || other.updatedByMembershipId == updatedByMembershipId)&&(identical(other.username, username) || other.username == username)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,const DeepCollectionEquality().hash(aliases),contactPerson,createdAt,createdByMembershipId,credit,id,name,openingBalance,phone,updatedAt,updatedByMembershipId,username,version);

@override
String toString() {
  return 'CustomerDetail(address: $address, aliases: $aliases, contactPerson: $contactPerson, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, credit: $credit, id: $id, name: $name, openingBalance: $openingBalance, phone: $phone, updatedAt: $updatedAt, updatedByMembershipId: $updatedByMembershipId, username: $username, version: $version)';
}


}

/// @nodoc
abstract mixin class $CustomerDetailCopyWith<$Res>  {
  factory $CustomerDetailCopyWith(CustomerDetail value, $Res Function(CustomerDetail) _then) = _$CustomerDetailCopyWithImpl;
@useResult
$Res call({
 String? address, List<CustomerAliasView>? aliases, String? contactPerson, DateTime? createdAt, String? createdByMembershipId, Credit? credit, String? id, String? name, OpeningBalance? openingBalance, String? phone, DateTime? updatedAt, String? updatedByMembershipId, String? username, int? version
});


$CreditCopyWith<$Res>? get credit;$OpeningBalanceCopyWith<$Res>? get openingBalance;

}
/// @nodoc
class _$CustomerDetailCopyWithImpl<$Res>
    implements $CustomerDetailCopyWith<$Res> {
  _$CustomerDetailCopyWithImpl(this._self, this._then);

  final CustomerDetail _self;
  final $Res Function(CustomerDetail) _then;

/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = freezed,Object? aliases = freezed,Object? contactPerson = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? credit = freezed,Object? id = freezed,Object? name = freezed,Object? openingBalance = freezed,Object? phone = freezed,Object? updatedAt = freezed,Object? updatedByMembershipId = freezed,Object? username = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,aliases: freezed == aliases ? _self.aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<CustomerAliasView>?,contactPerson: freezed == contactPerson ? _self.contactPerson : contactPerson // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as Credit?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,openingBalance: freezed == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as OpeningBalance?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedByMembershipId: freezed == updatedByMembershipId ? _self.updatedByMembershipId : updatedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreditCopyWith<$Res>? get credit {
    if (_self.credit == null) {
    return null;
  }

  return $CreditCopyWith<$Res>(_self.credit!, (value) {
    return _then(_self.copyWith(credit: value));
  });
}/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpeningBalanceCopyWith<$Res>? get openingBalance {
    if (_self.openingBalance == null) {
    return null;
  }

  return $OpeningBalanceCopyWith<$Res>(_self.openingBalance!, (value) {
    return _then(_self.copyWith(openingBalance: value));
  });
}
}


/// Adds pattern-matching-related methods to [CustomerDetail].
extension CustomerDetailPatterns on CustomerDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerDetail value)  $default,){
final _that = this;
switch (_that) {
case _CustomerDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerDetail value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? address,  List<CustomerAliasView>? aliases,  String? contactPerson,  DateTime? createdAt,  String? createdByMembershipId,  Credit? credit,  String? id,  String? name,  OpeningBalance? openingBalance,  String? phone,  DateTime? updatedAt,  String? updatedByMembershipId,  String? username,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerDetail() when $default != null:
return $default(_that.address,_that.aliases,_that.contactPerson,_that.createdAt,_that.createdByMembershipId,_that.credit,_that.id,_that.name,_that.openingBalance,_that.phone,_that.updatedAt,_that.updatedByMembershipId,_that.username,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? address,  List<CustomerAliasView>? aliases,  String? contactPerson,  DateTime? createdAt,  String? createdByMembershipId,  Credit? credit,  String? id,  String? name,  OpeningBalance? openingBalance,  String? phone,  DateTime? updatedAt,  String? updatedByMembershipId,  String? username,  int? version)  $default,) {final _that = this;
switch (_that) {
case _CustomerDetail():
return $default(_that.address,_that.aliases,_that.contactPerson,_that.createdAt,_that.createdByMembershipId,_that.credit,_that.id,_that.name,_that.openingBalance,_that.phone,_that.updatedAt,_that.updatedByMembershipId,_that.username,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? address,  List<CustomerAliasView>? aliases,  String? contactPerson,  DateTime? createdAt,  String? createdByMembershipId,  Credit? credit,  String? id,  String? name,  OpeningBalance? openingBalance,  String? phone,  DateTime? updatedAt,  String? updatedByMembershipId,  String? username,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _CustomerDetail() when $default != null:
return $default(_that.address,_that.aliases,_that.contactPerson,_that.createdAt,_that.createdByMembershipId,_that.credit,_that.id,_that.name,_that.openingBalance,_that.phone,_that.updatedAt,_that.updatedByMembershipId,_that.username,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerDetail implements CustomerDetail {
  const _CustomerDetail({this.address, final  List<CustomerAliasView>? aliases, this.contactPerson, this.createdAt, this.createdByMembershipId, this.credit, this.id, this.name, this.openingBalance, this.phone, this.updatedAt, this.updatedByMembershipId, this.username, this.version}): _aliases = aliases;
  factory _CustomerDetail.fromJson(Map<String, dynamic> json) => _$CustomerDetailFromJson(json);

@override final  String? address;
 final  List<CustomerAliasView>? _aliases;
@override List<CustomerAliasView>? get aliases {
  final value = _aliases;
  if (value == null) return null;
  if (_aliases is EqualUnmodifiableListView) return _aliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? contactPerson;
@override final  DateTime? createdAt;
@override final  String? createdByMembershipId;
/// <code>null</code> unless the caller holds {@link Permission#CUSTOMER_RECEIVABLES_READ Permission#CUSTOMER_RECEIVABLES_READ}
@override final  Credit? credit;
@override final  String? id;
@override final  String? name;
/// what the customer owed when added; <code>null</code> without one or without that.
///                        permission.
@override final  OpeningBalance? openingBalance;
@override final  String? phone;
@override final  DateTime? updatedAt;
@override final  String? updatedByMembershipId;
@override final  String? username;
@override final  int? version;

/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerDetailCopyWith<_CustomerDetail> get copyWith => __$CustomerDetailCopyWithImpl<_CustomerDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerDetail&&(identical(other.address, address) || other.address == address)&&const DeepCollectionEquality().equals(other._aliases, _aliases)&&(identical(other.contactPerson, contactPerson) || other.contactPerson == contactPerson)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedByMembershipId, updatedByMembershipId) || other.updatedByMembershipId == updatedByMembershipId)&&(identical(other.username, username) || other.username == username)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,const DeepCollectionEquality().hash(_aliases),contactPerson,createdAt,createdByMembershipId,credit,id,name,openingBalance,phone,updatedAt,updatedByMembershipId,username,version);

@override
String toString() {
  return 'CustomerDetail(address: $address, aliases: $aliases, contactPerson: $contactPerson, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, credit: $credit, id: $id, name: $name, openingBalance: $openingBalance, phone: $phone, updatedAt: $updatedAt, updatedByMembershipId: $updatedByMembershipId, username: $username, version: $version)';
}


}

/// @nodoc
abstract mixin class _$CustomerDetailCopyWith<$Res> implements $CustomerDetailCopyWith<$Res> {
  factory _$CustomerDetailCopyWith(_CustomerDetail value, $Res Function(_CustomerDetail) _then) = __$CustomerDetailCopyWithImpl;
@override @useResult
$Res call({
 String? address, List<CustomerAliasView>? aliases, String? contactPerson, DateTime? createdAt, String? createdByMembershipId, Credit? credit, String? id, String? name, OpeningBalance? openingBalance, String? phone, DateTime? updatedAt, String? updatedByMembershipId, String? username, int? version
});


@override $CreditCopyWith<$Res>? get credit;@override $OpeningBalanceCopyWith<$Res>? get openingBalance;

}
/// @nodoc
class __$CustomerDetailCopyWithImpl<$Res>
    implements _$CustomerDetailCopyWith<$Res> {
  __$CustomerDetailCopyWithImpl(this._self, this._then);

  final _CustomerDetail _self;
  final $Res Function(_CustomerDetail) _then;

/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = freezed,Object? aliases = freezed,Object? contactPerson = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? credit = freezed,Object? id = freezed,Object? name = freezed,Object? openingBalance = freezed,Object? phone = freezed,Object? updatedAt = freezed,Object? updatedByMembershipId = freezed,Object? username = freezed,Object? version = freezed,}) {
  return _then(_CustomerDetail(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,aliases: freezed == aliases ? _self._aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<CustomerAliasView>?,contactPerson: freezed == contactPerson ? _self.contactPerson : contactPerson // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as Credit?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,openingBalance: freezed == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as OpeningBalance?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedByMembershipId: freezed == updatedByMembershipId ? _self.updatedByMembershipId : updatedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreditCopyWith<$Res>? get credit {
    if (_self.credit == null) {
    return null;
  }

  return $CreditCopyWith<$Res>(_self.credit!, (value) {
    return _then(_self.copyWith(credit: value));
  });
}/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpeningBalanceCopyWith<$Res>? get openingBalance {
    if (_self.openingBalance == null) {
    return null;
  }

  return $OpeningBalanceCopyWith<$Res>(_self.openingBalance!, (value) {
    return _then(_self.copyWith(openingBalance: value));
  });
}
}

// dart format on
