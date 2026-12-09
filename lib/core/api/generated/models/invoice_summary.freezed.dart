// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvoiceSummary {

 DateTime? get createdAt; InvoiceCustomerView? get customer; String? get dueDate; String? get id; String? get invoiceDate; InvoiceSummaryKind? get kind; String? get number; int? get outstandingAmount; bool? get overdue; InvoiceSummaryReviewStatus? get reviewStatus; InvoiceSummaryStatus? get status; int? get totalAmount;
/// Create a copy of InvoiceSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceSummaryCopyWith<InvoiceSummary> get copyWith => _$InvoiceSummaryCopyWithImpl<InvoiceSummary>(this as InvoiceSummary, _$identity);

  /// Serializes this InvoiceSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceSummary&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.outstandingAmount, outstandingAmount) || other.outstandingAmount == outstandingAmount)&&(identical(other.overdue, overdue) || other.overdue == overdue)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,customer,dueDate,id,invoiceDate,kind,number,outstandingAmount,overdue,reviewStatus,status,totalAmount);

@override
String toString() {
  return 'InvoiceSummary(createdAt: $createdAt, customer: $customer, dueDate: $dueDate, id: $id, invoiceDate: $invoiceDate, kind: $kind, number: $number, outstandingAmount: $outstandingAmount, overdue: $overdue, reviewStatus: $reviewStatus, status: $status, totalAmount: $totalAmount)';
}


}

/// @nodoc
abstract mixin class $InvoiceSummaryCopyWith<$Res>  {
  factory $InvoiceSummaryCopyWith(InvoiceSummary value, $Res Function(InvoiceSummary) _then) = _$InvoiceSummaryCopyWithImpl;
@useResult
$Res call({
 DateTime? createdAt, InvoiceCustomerView? customer, String? dueDate, String? id, String? invoiceDate, InvoiceSummaryKind? kind, String? number, int? outstandingAmount, bool? overdue, InvoiceSummaryReviewStatus? reviewStatus, InvoiceSummaryStatus? status, int? totalAmount
});


$InvoiceCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class _$InvoiceSummaryCopyWithImpl<$Res>
    implements $InvoiceSummaryCopyWith<$Res> {
  _$InvoiceSummaryCopyWithImpl(this._self, this._then);

  final InvoiceSummary _self;
  final $Res Function(InvoiceSummary) _then;

/// Create a copy of InvoiceSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createdAt = freezed,Object? customer = freezed,Object? dueDate = freezed,Object? id = freezed,Object? invoiceDate = freezed,Object? kind = freezed,Object? number = freezed,Object? outstandingAmount = freezed,Object? overdue = freezed,Object? reviewStatus = freezed,Object? status = freezed,Object? totalAmount = freezed,}) {
  return _then(_self.copyWith(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as InvoiceCustomerView?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceDate: freezed == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as InvoiceSummaryKind?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,outstandingAmount: freezed == outstandingAmount ? _self.outstandingAmount : outstandingAmount // ignore: cast_nullable_to_non_nullable
as int?,overdue: freezed == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as bool?,reviewStatus: freezed == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as InvoiceSummaryReviewStatus?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InvoiceSummaryStatus?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of InvoiceSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InvoiceCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $InvoiceCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [InvoiceSummary].
extension InvoiceSummaryPatterns on InvoiceSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceSummary value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceSummary value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? createdAt,  InvoiceCustomerView? customer,  String? dueDate,  String? id,  String? invoiceDate,  InvoiceSummaryKind? kind,  String? number,  int? outstandingAmount,  bool? overdue,  InvoiceSummaryReviewStatus? reviewStatus,  InvoiceSummaryStatus? status,  int? totalAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvoiceSummary() when $default != null:
return $default(_that.createdAt,_that.customer,_that.dueDate,_that.id,_that.invoiceDate,_that.kind,_that.number,_that.outstandingAmount,_that.overdue,_that.reviewStatus,_that.status,_that.totalAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? createdAt,  InvoiceCustomerView? customer,  String? dueDate,  String? id,  String? invoiceDate,  InvoiceSummaryKind? kind,  String? number,  int? outstandingAmount,  bool? overdue,  InvoiceSummaryReviewStatus? reviewStatus,  InvoiceSummaryStatus? status,  int? totalAmount)  $default,) {final _that = this;
switch (_that) {
case _InvoiceSummary():
return $default(_that.createdAt,_that.customer,_that.dueDate,_that.id,_that.invoiceDate,_that.kind,_that.number,_that.outstandingAmount,_that.overdue,_that.reviewStatus,_that.status,_that.totalAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? createdAt,  InvoiceCustomerView? customer,  String? dueDate,  String? id,  String? invoiceDate,  InvoiceSummaryKind? kind,  String? number,  int? outstandingAmount,  bool? overdue,  InvoiceSummaryReviewStatus? reviewStatus,  InvoiceSummaryStatus? status,  int? totalAmount)?  $default,) {final _that = this;
switch (_that) {
case _InvoiceSummary() when $default != null:
return $default(_that.createdAt,_that.customer,_that.dueDate,_that.id,_that.invoiceDate,_that.kind,_that.number,_that.outstandingAmount,_that.overdue,_that.reviewStatus,_that.status,_that.totalAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvoiceSummary implements InvoiceSummary {
  const _InvoiceSummary({this.createdAt, this.customer, this.dueDate, this.id, this.invoiceDate, this.kind, this.number, this.outstandingAmount, this.overdue, this.reviewStatus, this.status, this.totalAmount});
  factory _InvoiceSummary.fromJson(Map<String, dynamic> json) => _$InvoiceSummaryFromJson(json);

@override final  DateTime? createdAt;
@override final  InvoiceCustomerView? customer;
@override final  String? dueDate;
@override final  String? id;
@override final  String? invoiceDate;
@override final  InvoiceSummaryKind? kind;
@override final  String? number;
@override final  int? outstandingAmount;
@override final  bool? overdue;
@override final  InvoiceSummaryReviewStatus? reviewStatus;
@override final  InvoiceSummaryStatus? status;
@override final  int? totalAmount;

/// Create a copy of InvoiceSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceSummaryCopyWith<_InvoiceSummary> get copyWith => __$InvoiceSummaryCopyWithImpl<_InvoiceSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceSummary&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.outstandingAmount, outstandingAmount) || other.outstandingAmount == outstandingAmount)&&(identical(other.overdue, overdue) || other.overdue == overdue)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,customer,dueDate,id,invoiceDate,kind,number,outstandingAmount,overdue,reviewStatus,status,totalAmount);

@override
String toString() {
  return 'InvoiceSummary(createdAt: $createdAt, customer: $customer, dueDate: $dueDate, id: $id, invoiceDate: $invoiceDate, kind: $kind, number: $number, outstandingAmount: $outstandingAmount, overdue: $overdue, reviewStatus: $reviewStatus, status: $status, totalAmount: $totalAmount)';
}


}

/// @nodoc
abstract mixin class _$InvoiceSummaryCopyWith<$Res> implements $InvoiceSummaryCopyWith<$Res> {
  factory _$InvoiceSummaryCopyWith(_InvoiceSummary value, $Res Function(_InvoiceSummary) _then) = __$InvoiceSummaryCopyWithImpl;
@override @useResult
$Res call({
 DateTime? createdAt, InvoiceCustomerView? customer, String? dueDate, String? id, String? invoiceDate, InvoiceSummaryKind? kind, String? number, int? outstandingAmount, bool? overdue, InvoiceSummaryReviewStatus? reviewStatus, InvoiceSummaryStatus? status, int? totalAmount
});


@override $InvoiceCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class __$InvoiceSummaryCopyWithImpl<$Res>
    implements _$InvoiceSummaryCopyWith<$Res> {
  __$InvoiceSummaryCopyWithImpl(this._self, this._then);

  final _InvoiceSummary _self;
  final $Res Function(_InvoiceSummary) _then;

/// Create a copy of InvoiceSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createdAt = freezed,Object? customer = freezed,Object? dueDate = freezed,Object? id = freezed,Object? invoiceDate = freezed,Object? kind = freezed,Object? number = freezed,Object? outstandingAmount = freezed,Object? overdue = freezed,Object? reviewStatus = freezed,Object? status = freezed,Object? totalAmount = freezed,}) {
  return _then(_InvoiceSummary(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as InvoiceCustomerView?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceDate: freezed == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as InvoiceSummaryKind?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,outstandingAmount: freezed == outstandingAmount ? _self.outstandingAmount : outstandingAmount // ignore: cast_nullable_to_non_nullable
as int?,overdue: freezed == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as bool?,reviewStatus: freezed == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as InvoiceSummaryReviewStatus?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InvoiceSummaryStatus?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of InvoiceSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InvoiceCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $InvoiceCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
