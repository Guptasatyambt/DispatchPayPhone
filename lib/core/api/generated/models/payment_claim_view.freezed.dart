// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_claim_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentClaimView {

 int? get amount; DateTime? get createdAt; PaymentClaimCustomerView? get customer; String? get id; List<ClaimInvoiceView>? get invoices; PaymentClaimViewMethod? get method; String? get note; String? get number; String? get paidOn;/// its proof files, oldest first; expired uploads left out
 List<ProofView>? get proofs; String? get reference; PaymentClaimViewStatus? get status; String? get submittedByMembershipId; int? get version; String? get withdrawalNote; DateTime? get withdrawnAt; String? get withdrawnByMembershipId;
/// Create a copy of PaymentClaimView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentClaimViewCopyWith<PaymentClaimView> get copyWith => _$PaymentClaimViewCopyWithImpl<PaymentClaimView>(this as PaymentClaimView, _$identity);

  /// Serializes this PaymentClaimView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentClaimView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.invoices, invoices)&&(identical(other.method, method) || other.method == method)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.paidOn, paidOn) || other.paidOn == paidOn)&&const DeepCollectionEquality().equals(other.proofs, proofs)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.status, status) || other.status == status)&&(identical(other.submittedByMembershipId, submittedByMembershipId) || other.submittedByMembershipId == submittedByMembershipId)&&(identical(other.version, version) || other.version == version)&&(identical(other.withdrawalNote, withdrawalNote) || other.withdrawalNote == withdrawalNote)&&(identical(other.withdrawnAt, withdrawnAt) || other.withdrawnAt == withdrawnAt)&&(identical(other.withdrawnByMembershipId, withdrawnByMembershipId) || other.withdrawnByMembershipId == withdrawnByMembershipId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,createdAt,customer,id,const DeepCollectionEquality().hash(invoices),method,note,number,paidOn,const DeepCollectionEquality().hash(proofs),reference,status,submittedByMembershipId,version,withdrawalNote,withdrawnAt,withdrawnByMembershipId);

@override
String toString() {
  return 'PaymentClaimView(amount: $amount, createdAt: $createdAt, customer: $customer, id: $id, invoices: $invoices, method: $method, note: $note, number: $number, paidOn: $paidOn, proofs: $proofs, reference: $reference, status: $status, submittedByMembershipId: $submittedByMembershipId, version: $version, withdrawalNote: $withdrawalNote, withdrawnAt: $withdrawnAt, withdrawnByMembershipId: $withdrawnByMembershipId)';
}


}

/// @nodoc
abstract mixin class $PaymentClaimViewCopyWith<$Res>  {
  factory $PaymentClaimViewCopyWith(PaymentClaimView value, $Res Function(PaymentClaimView) _then) = _$PaymentClaimViewCopyWithImpl;
@useResult
$Res call({
 int? amount, DateTime? createdAt, PaymentClaimCustomerView? customer, String? id, List<ClaimInvoiceView>? invoices, PaymentClaimViewMethod? method, String? note, String? number, String? paidOn, List<ProofView>? proofs, String? reference, PaymentClaimViewStatus? status, String? submittedByMembershipId, int? version, String? withdrawalNote, DateTime? withdrawnAt, String? withdrawnByMembershipId
});


$PaymentClaimCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class _$PaymentClaimViewCopyWithImpl<$Res>
    implements $PaymentClaimViewCopyWith<$Res> {
  _$PaymentClaimViewCopyWithImpl(this._self, this._then);

  final PaymentClaimView _self;
  final $Res Function(PaymentClaimView) _then;

/// Create a copy of PaymentClaimView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? id = freezed,Object? invoices = freezed,Object? method = freezed,Object? note = freezed,Object? number = freezed,Object? paidOn = freezed,Object? proofs = freezed,Object? reference = freezed,Object? status = freezed,Object? submittedByMembershipId = freezed,Object? version = freezed,Object? withdrawalNote = freezed,Object? withdrawnAt = freezed,Object? withdrawnByMembershipId = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as PaymentClaimCustomerView?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoices: freezed == invoices ? _self.invoices : invoices // ignore: cast_nullable_to_non_nullable
as List<ClaimInvoiceView>?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as PaymentClaimViewMethod?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paidOn: freezed == paidOn ? _self.paidOn : paidOn // ignore: cast_nullable_to_non_nullable
as String?,proofs: freezed == proofs ? _self.proofs : proofs // ignore: cast_nullable_to_non_nullable
as List<ProofView>?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PaymentClaimViewStatus?,submittedByMembershipId: freezed == submittedByMembershipId ? _self.submittedByMembershipId : submittedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,withdrawalNote: freezed == withdrawalNote ? _self.withdrawalNote : withdrawalNote // ignore: cast_nullable_to_non_nullable
as String?,withdrawnAt: freezed == withdrawnAt ? _self.withdrawnAt : withdrawnAt // ignore: cast_nullable_to_non_nullable
as DateTime?,withdrawnByMembershipId: freezed == withdrawnByMembershipId ? _self.withdrawnByMembershipId : withdrawnByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PaymentClaimView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentClaimCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $PaymentClaimCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [PaymentClaimView].
extension PaymentClaimViewPatterns on PaymentClaimView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentClaimView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentClaimView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentClaimView value)  $default,){
final _that = this;
switch (_that) {
case _PaymentClaimView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentClaimView value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentClaimView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  DateTime? createdAt,  PaymentClaimCustomerView? customer,  String? id,  List<ClaimInvoiceView>? invoices,  PaymentClaimViewMethod? method,  String? note,  String? number,  String? paidOn,  List<ProofView>? proofs,  String? reference,  PaymentClaimViewStatus? status,  String? submittedByMembershipId,  int? version,  String? withdrawalNote,  DateTime? withdrawnAt,  String? withdrawnByMembershipId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentClaimView() when $default != null:
return $default(_that.amount,_that.createdAt,_that.customer,_that.id,_that.invoices,_that.method,_that.note,_that.number,_that.paidOn,_that.proofs,_that.reference,_that.status,_that.submittedByMembershipId,_that.version,_that.withdrawalNote,_that.withdrawnAt,_that.withdrawnByMembershipId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  DateTime? createdAt,  PaymentClaimCustomerView? customer,  String? id,  List<ClaimInvoiceView>? invoices,  PaymentClaimViewMethod? method,  String? note,  String? number,  String? paidOn,  List<ProofView>? proofs,  String? reference,  PaymentClaimViewStatus? status,  String? submittedByMembershipId,  int? version,  String? withdrawalNote,  DateTime? withdrawnAt,  String? withdrawnByMembershipId)  $default,) {final _that = this;
switch (_that) {
case _PaymentClaimView():
return $default(_that.amount,_that.createdAt,_that.customer,_that.id,_that.invoices,_that.method,_that.note,_that.number,_that.paidOn,_that.proofs,_that.reference,_that.status,_that.submittedByMembershipId,_that.version,_that.withdrawalNote,_that.withdrawnAt,_that.withdrawnByMembershipId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  DateTime? createdAt,  PaymentClaimCustomerView? customer,  String? id,  List<ClaimInvoiceView>? invoices,  PaymentClaimViewMethod? method,  String? note,  String? number,  String? paidOn,  List<ProofView>? proofs,  String? reference,  PaymentClaimViewStatus? status,  String? submittedByMembershipId,  int? version,  String? withdrawalNote,  DateTime? withdrawnAt,  String? withdrawnByMembershipId)?  $default,) {final _that = this;
switch (_that) {
case _PaymentClaimView() when $default != null:
return $default(_that.amount,_that.createdAt,_that.customer,_that.id,_that.invoices,_that.method,_that.note,_that.number,_that.paidOn,_that.proofs,_that.reference,_that.status,_that.submittedByMembershipId,_that.version,_that.withdrawalNote,_that.withdrawnAt,_that.withdrawnByMembershipId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentClaimView implements PaymentClaimView {
  const _PaymentClaimView({this.amount, this.createdAt, this.customer, this.id, final  List<ClaimInvoiceView>? invoices, this.method, this.note, this.number, this.paidOn, final  List<ProofView>? proofs, this.reference, this.status, this.submittedByMembershipId, this.version, this.withdrawalNote, this.withdrawnAt, this.withdrawnByMembershipId}): _invoices = invoices,_proofs = proofs;
  factory _PaymentClaimView.fromJson(Map<String, dynamic> json) => _$PaymentClaimViewFromJson(json);

@override final  int? amount;
@override final  DateTime? createdAt;
@override final  PaymentClaimCustomerView? customer;
@override final  String? id;
 final  List<ClaimInvoiceView>? _invoices;
@override List<ClaimInvoiceView>? get invoices {
  final value = _invoices;
  if (value == null) return null;
  if (_invoices is EqualUnmodifiableListView) return _invoices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  PaymentClaimViewMethod? method;
@override final  String? note;
@override final  String? number;
@override final  String? paidOn;
/// its proof files, oldest first; expired uploads left out
 final  List<ProofView>? _proofs;
/// its proof files, oldest first; expired uploads left out
@override List<ProofView>? get proofs {
  final value = _proofs;
  if (value == null) return null;
  if (_proofs is EqualUnmodifiableListView) return _proofs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? reference;
@override final  PaymentClaimViewStatus? status;
@override final  String? submittedByMembershipId;
@override final  int? version;
@override final  String? withdrawalNote;
@override final  DateTime? withdrawnAt;
@override final  String? withdrawnByMembershipId;

/// Create a copy of PaymentClaimView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentClaimViewCopyWith<_PaymentClaimView> get copyWith => __$PaymentClaimViewCopyWithImpl<_PaymentClaimView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentClaimViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentClaimView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._invoices, _invoices)&&(identical(other.method, method) || other.method == method)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.paidOn, paidOn) || other.paidOn == paidOn)&&const DeepCollectionEquality().equals(other._proofs, _proofs)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.status, status) || other.status == status)&&(identical(other.submittedByMembershipId, submittedByMembershipId) || other.submittedByMembershipId == submittedByMembershipId)&&(identical(other.version, version) || other.version == version)&&(identical(other.withdrawalNote, withdrawalNote) || other.withdrawalNote == withdrawalNote)&&(identical(other.withdrawnAt, withdrawnAt) || other.withdrawnAt == withdrawnAt)&&(identical(other.withdrawnByMembershipId, withdrawnByMembershipId) || other.withdrawnByMembershipId == withdrawnByMembershipId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,createdAt,customer,id,const DeepCollectionEquality().hash(_invoices),method,note,number,paidOn,const DeepCollectionEquality().hash(_proofs),reference,status,submittedByMembershipId,version,withdrawalNote,withdrawnAt,withdrawnByMembershipId);

@override
String toString() {
  return 'PaymentClaimView(amount: $amount, createdAt: $createdAt, customer: $customer, id: $id, invoices: $invoices, method: $method, note: $note, number: $number, paidOn: $paidOn, proofs: $proofs, reference: $reference, status: $status, submittedByMembershipId: $submittedByMembershipId, version: $version, withdrawalNote: $withdrawalNote, withdrawnAt: $withdrawnAt, withdrawnByMembershipId: $withdrawnByMembershipId)';
}


}

/// @nodoc
abstract mixin class _$PaymentClaimViewCopyWith<$Res> implements $PaymentClaimViewCopyWith<$Res> {
  factory _$PaymentClaimViewCopyWith(_PaymentClaimView value, $Res Function(_PaymentClaimView) _then) = __$PaymentClaimViewCopyWithImpl;
@override @useResult
$Res call({
 int? amount, DateTime? createdAt, PaymentClaimCustomerView? customer, String? id, List<ClaimInvoiceView>? invoices, PaymentClaimViewMethod? method, String? note, String? number, String? paidOn, List<ProofView>? proofs, String? reference, PaymentClaimViewStatus? status, String? submittedByMembershipId, int? version, String? withdrawalNote, DateTime? withdrawnAt, String? withdrawnByMembershipId
});


@override $PaymentClaimCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class __$PaymentClaimViewCopyWithImpl<$Res>
    implements _$PaymentClaimViewCopyWith<$Res> {
  __$PaymentClaimViewCopyWithImpl(this._self, this._then);

  final _PaymentClaimView _self;
  final $Res Function(_PaymentClaimView) _then;

/// Create a copy of PaymentClaimView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? id = freezed,Object? invoices = freezed,Object? method = freezed,Object? note = freezed,Object? number = freezed,Object? paidOn = freezed,Object? proofs = freezed,Object? reference = freezed,Object? status = freezed,Object? submittedByMembershipId = freezed,Object? version = freezed,Object? withdrawalNote = freezed,Object? withdrawnAt = freezed,Object? withdrawnByMembershipId = freezed,}) {
  return _then(_PaymentClaimView(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as PaymentClaimCustomerView?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoices: freezed == invoices ? _self._invoices : invoices // ignore: cast_nullable_to_non_nullable
as List<ClaimInvoiceView>?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as PaymentClaimViewMethod?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,paidOn: freezed == paidOn ? _self.paidOn : paidOn // ignore: cast_nullable_to_non_nullable
as String?,proofs: freezed == proofs ? _self._proofs : proofs // ignore: cast_nullable_to_non_nullable
as List<ProofView>?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PaymentClaimViewStatus?,submittedByMembershipId: freezed == submittedByMembershipId ? _self.submittedByMembershipId : submittedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,withdrawalNote: freezed == withdrawalNote ? _self.withdrawalNote : withdrawalNote // ignore: cast_nullable_to_non_nullable
as String?,withdrawnAt: freezed == withdrawnAt ? _self.withdrawnAt : withdrawnAt // ignore: cast_nullable_to_non_nullable
as DateTime?,withdrawnByMembershipId: freezed == withdrawnByMembershipId ? _self.withdrawnByMembershipId : withdrawnByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PaymentClaimView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentClaimCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $PaymentClaimCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
