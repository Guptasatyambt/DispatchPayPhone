// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_credit_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BankCreditView {

 int? get amount; BankCreditAccountView? get bankAccount; DateTime? get createdAt;/// while <code>ASSIGNED</code>
 BankCreditCustomerView? get customer; String? get description; String? get duplicateOfId; String? get id; String? get importId; String? get number;/// the payment it settles while <code>ASSIGNED</code> or <code>LINKED</code>
 String? get paymentId;/// every payment it settled, reversed ones too, oldest first
 List<SettledPaymentView>? get payments; String? get reference; String? get reviewNote;/// why it needed review, if it did
 String? get reviewReason; DateTime? get reviewedAt; String? get reviewedByMembershipId; BankCreditViewStatus? get status; String? get txnDate; int? get version;
/// Create a copy of BankCreditView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankCreditViewCopyWith<BankCreditView> get copyWith => _$BankCreditViewCopyWithImpl<BankCreditView>(this as BankCreditView, _$identity);

  /// Serializes this BankCreditView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankCreditView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bankAccount, bankAccount) || other.bankAccount == bankAccount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.description, description) || other.description == description)&&(identical(other.duplicateOfId, duplicateOfId) || other.duplicateOfId == duplicateOfId)&&(identical(other.id, id) || other.id == id)&&(identical(other.importId, importId) || other.importId == importId)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&const DeepCollectionEquality().equals(other.payments, payments)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.reviewReason, reviewReason) || other.reviewReason == reviewReason)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.reviewedByMembershipId, reviewedByMembershipId) || other.reviewedByMembershipId == reviewedByMembershipId)&&(identical(other.status, status) || other.status == status)&&(identical(other.txnDate, txnDate) || other.txnDate == txnDate)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,amount,bankAccount,createdAt,customer,description,duplicateOfId,id,importId,number,paymentId,const DeepCollectionEquality().hash(payments),reference,reviewNote,reviewReason,reviewedAt,reviewedByMembershipId,status,txnDate,version]);

@override
String toString() {
  return 'BankCreditView(amount: $amount, bankAccount: $bankAccount, createdAt: $createdAt, customer: $customer, description: $description, duplicateOfId: $duplicateOfId, id: $id, importId: $importId, number: $number, paymentId: $paymentId, payments: $payments, reference: $reference, reviewNote: $reviewNote, reviewReason: $reviewReason, reviewedAt: $reviewedAt, reviewedByMembershipId: $reviewedByMembershipId, status: $status, txnDate: $txnDate, version: $version)';
}


}

/// @nodoc
abstract mixin class $BankCreditViewCopyWith<$Res>  {
  factory $BankCreditViewCopyWith(BankCreditView value, $Res Function(BankCreditView) _then) = _$BankCreditViewCopyWithImpl;
@useResult
$Res call({
 int? amount, BankCreditAccountView? bankAccount, DateTime? createdAt, BankCreditCustomerView? customer, String? description, String? duplicateOfId, String? id, String? importId, String? number, String? paymentId, List<SettledPaymentView>? payments, String? reference, String? reviewNote, String? reviewReason, DateTime? reviewedAt, String? reviewedByMembershipId, BankCreditViewStatus? status, String? txnDate, int? version
});


$BankCreditAccountViewCopyWith<$Res>? get bankAccount;$BankCreditCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class _$BankCreditViewCopyWithImpl<$Res>
    implements $BankCreditViewCopyWith<$Res> {
  _$BankCreditViewCopyWithImpl(this._self, this._then);

  final BankCreditView _self;
  final $Res Function(BankCreditView) _then;

/// Create a copy of BankCreditView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? bankAccount = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? description = freezed,Object? duplicateOfId = freezed,Object? id = freezed,Object? importId = freezed,Object? number = freezed,Object? paymentId = freezed,Object? payments = freezed,Object? reference = freezed,Object? reviewNote = freezed,Object? reviewReason = freezed,Object? reviewedAt = freezed,Object? reviewedByMembershipId = freezed,Object? status = freezed,Object? txnDate = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,bankAccount: freezed == bankAccount ? _self.bankAccount : bankAccount // ignore: cast_nullable_to_non_nullable
as BankCreditAccountView?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as BankCreditCustomerView?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,duplicateOfId: freezed == duplicateOfId ? _self.duplicateOfId : duplicateOfId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,importId: freezed == importId ? _self.importId : importId // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,payments: freezed == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as List<SettledPaymentView>?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewReason: freezed == reviewReason ? _self.reviewReason : reviewReason // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reviewedByMembershipId: freezed == reviewedByMembershipId ? _self.reviewedByMembershipId : reviewedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BankCreditViewStatus?,txnDate: freezed == txnDate ? _self.txnDate : txnDate // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of BankCreditView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BankCreditAccountViewCopyWith<$Res>? get bankAccount {
    if (_self.bankAccount == null) {
    return null;
  }

  return $BankCreditAccountViewCopyWith<$Res>(_self.bankAccount!, (value) {
    return _then(_self.copyWith(bankAccount: value));
  });
}/// Create a copy of BankCreditView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BankCreditCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $BankCreditCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [BankCreditView].
extension BankCreditViewPatterns on BankCreditView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankCreditView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankCreditView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankCreditView value)  $default,){
final _that = this;
switch (_that) {
case _BankCreditView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankCreditView value)?  $default,){
final _that = this;
switch (_that) {
case _BankCreditView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  BankCreditAccountView? bankAccount,  DateTime? createdAt,  BankCreditCustomerView? customer,  String? description,  String? duplicateOfId,  String? id,  String? importId,  String? number,  String? paymentId,  List<SettledPaymentView>? payments,  String? reference,  String? reviewNote,  String? reviewReason,  DateTime? reviewedAt,  String? reviewedByMembershipId,  BankCreditViewStatus? status,  String? txnDate,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankCreditView() when $default != null:
return $default(_that.amount,_that.bankAccount,_that.createdAt,_that.customer,_that.description,_that.duplicateOfId,_that.id,_that.importId,_that.number,_that.paymentId,_that.payments,_that.reference,_that.reviewNote,_that.reviewReason,_that.reviewedAt,_that.reviewedByMembershipId,_that.status,_that.txnDate,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  BankCreditAccountView? bankAccount,  DateTime? createdAt,  BankCreditCustomerView? customer,  String? description,  String? duplicateOfId,  String? id,  String? importId,  String? number,  String? paymentId,  List<SettledPaymentView>? payments,  String? reference,  String? reviewNote,  String? reviewReason,  DateTime? reviewedAt,  String? reviewedByMembershipId,  BankCreditViewStatus? status,  String? txnDate,  int? version)  $default,) {final _that = this;
switch (_that) {
case _BankCreditView():
return $default(_that.amount,_that.bankAccount,_that.createdAt,_that.customer,_that.description,_that.duplicateOfId,_that.id,_that.importId,_that.number,_that.paymentId,_that.payments,_that.reference,_that.reviewNote,_that.reviewReason,_that.reviewedAt,_that.reviewedByMembershipId,_that.status,_that.txnDate,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  BankCreditAccountView? bankAccount,  DateTime? createdAt,  BankCreditCustomerView? customer,  String? description,  String? duplicateOfId,  String? id,  String? importId,  String? number,  String? paymentId,  List<SettledPaymentView>? payments,  String? reference,  String? reviewNote,  String? reviewReason,  DateTime? reviewedAt,  String? reviewedByMembershipId,  BankCreditViewStatus? status,  String? txnDate,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _BankCreditView() when $default != null:
return $default(_that.amount,_that.bankAccount,_that.createdAt,_that.customer,_that.description,_that.duplicateOfId,_that.id,_that.importId,_that.number,_that.paymentId,_that.payments,_that.reference,_that.reviewNote,_that.reviewReason,_that.reviewedAt,_that.reviewedByMembershipId,_that.status,_that.txnDate,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BankCreditView implements BankCreditView {
  const _BankCreditView({this.amount, this.bankAccount, this.createdAt, this.customer, this.description, this.duplicateOfId, this.id, this.importId, this.number, this.paymentId, final  List<SettledPaymentView>? payments, this.reference, this.reviewNote, this.reviewReason, this.reviewedAt, this.reviewedByMembershipId, this.status, this.txnDate, this.version}): _payments = payments;
  factory _BankCreditView.fromJson(Map<String, dynamic> json) => _$BankCreditViewFromJson(json);

@override final  int? amount;
@override final  BankCreditAccountView? bankAccount;
@override final  DateTime? createdAt;
/// while <code>ASSIGNED</code>
@override final  BankCreditCustomerView? customer;
@override final  String? description;
@override final  String? duplicateOfId;
@override final  String? id;
@override final  String? importId;
@override final  String? number;
/// the payment it settles while <code>ASSIGNED</code> or <code>LINKED</code>
@override final  String? paymentId;
/// every payment it settled, reversed ones too, oldest first
 final  List<SettledPaymentView>? _payments;
/// every payment it settled, reversed ones too, oldest first
@override List<SettledPaymentView>? get payments {
  final value = _payments;
  if (value == null) return null;
  if (_payments is EqualUnmodifiableListView) return _payments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? reference;
@override final  String? reviewNote;
/// why it needed review, if it did
@override final  String? reviewReason;
@override final  DateTime? reviewedAt;
@override final  String? reviewedByMembershipId;
@override final  BankCreditViewStatus? status;
@override final  String? txnDate;
@override final  int? version;

/// Create a copy of BankCreditView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankCreditViewCopyWith<_BankCreditView> get copyWith => __$BankCreditViewCopyWithImpl<_BankCreditView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankCreditViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankCreditView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bankAccount, bankAccount) || other.bankAccount == bankAccount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.description, description) || other.description == description)&&(identical(other.duplicateOfId, duplicateOfId) || other.duplicateOfId == duplicateOfId)&&(identical(other.id, id) || other.id == id)&&(identical(other.importId, importId) || other.importId == importId)&&(identical(other.number, number) || other.number == number)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&const DeepCollectionEquality().equals(other._payments, _payments)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.reviewReason, reviewReason) || other.reviewReason == reviewReason)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.reviewedByMembershipId, reviewedByMembershipId) || other.reviewedByMembershipId == reviewedByMembershipId)&&(identical(other.status, status) || other.status == status)&&(identical(other.txnDate, txnDate) || other.txnDate == txnDate)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,amount,bankAccount,createdAt,customer,description,duplicateOfId,id,importId,number,paymentId,const DeepCollectionEquality().hash(_payments),reference,reviewNote,reviewReason,reviewedAt,reviewedByMembershipId,status,txnDate,version]);

@override
String toString() {
  return 'BankCreditView(amount: $amount, bankAccount: $bankAccount, createdAt: $createdAt, customer: $customer, description: $description, duplicateOfId: $duplicateOfId, id: $id, importId: $importId, number: $number, paymentId: $paymentId, payments: $payments, reference: $reference, reviewNote: $reviewNote, reviewReason: $reviewReason, reviewedAt: $reviewedAt, reviewedByMembershipId: $reviewedByMembershipId, status: $status, txnDate: $txnDate, version: $version)';
}


}

/// @nodoc
abstract mixin class _$BankCreditViewCopyWith<$Res> implements $BankCreditViewCopyWith<$Res> {
  factory _$BankCreditViewCopyWith(_BankCreditView value, $Res Function(_BankCreditView) _then) = __$BankCreditViewCopyWithImpl;
@override @useResult
$Res call({
 int? amount, BankCreditAccountView? bankAccount, DateTime? createdAt, BankCreditCustomerView? customer, String? description, String? duplicateOfId, String? id, String? importId, String? number, String? paymentId, List<SettledPaymentView>? payments, String? reference, String? reviewNote, String? reviewReason, DateTime? reviewedAt, String? reviewedByMembershipId, BankCreditViewStatus? status, String? txnDate, int? version
});


@override $BankCreditAccountViewCopyWith<$Res>? get bankAccount;@override $BankCreditCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class __$BankCreditViewCopyWithImpl<$Res>
    implements _$BankCreditViewCopyWith<$Res> {
  __$BankCreditViewCopyWithImpl(this._self, this._then);

  final _BankCreditView _self;
  final $Res Function(_BankCreditView) _then;

/// Create a copy of BankCreditView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? bankAccount = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? description = freezed,Object? duplicateOfId = freezed,Object? id = freezed,Object? importId = freezed,Object? number = freezed,Object? paymentId = freezed,Object? payments = freezed,Object? reference = freezed,Object? reviewNote = freezed,Object? reviewReason = freezed,Object? reviewedAt = freezed,Object? reviewedByMembershipId = freezed,Object? status = freezed,Object? txnDate = freezed,Object? version = freezed,}) {
  return _then(_BankCreditView(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,bankAccount: freezed == bankAccount ? _self.bankAccount : bankAccount // ignore: cast_nullable_to_non_nullable
as BankCreditAccountView?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as BankCreditCustomerView?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,duplicateOfId: freezed == duplicateOfId ? _self.duplicateOfId : duplicateOfId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,importId: freezed == importId ? _self.importId : importId // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,payments: freezed == payments ? _self._payments : payments // ignore: cast_nullable_to_non_nullable
as List<SettledPaymentView>?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewReason: freezed == reviewReason ? _self.reviewReason : reviewReason // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reviewedByMembershipId: freezed == reviewedByMembershipId ? _self.reviewedByMembershipId : reviewedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BankCreditViewStatus?,txnDate: freezed == txnDate ? _self.txnDate : txnDate // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of BankCreditView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BankCreditAccountViewCopyWith<$Res>? get bankAccount {
    if (_self.bankAccount == null) {
    return null;
  }

  return $BankCreditAccountViewCopyWith<$Res>(_self.bankAccount!, (value) {
    return _then(_self.copyWith(bankAccount: value));
  });
}/// Create a copy of BankCreditView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BankCreditCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $BankCreditCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
