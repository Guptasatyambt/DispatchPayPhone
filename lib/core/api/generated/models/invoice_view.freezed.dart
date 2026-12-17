// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvoiceView {

 int? get adjustedAmount; int? get allocatedAmount; List<InvoiceChargeView>? get charges; int? get chargesAmount; DateTime? get createdAt; String? get createdByMembershipId; int? get creditedAmount; List<CreditRef>? get credits; InvoiceCustomerView? get customer; int? get discountAmount; List<DispatchLinkView>? get dispatches; String? get dueDate; int? get goodsAmount; String? get id; String? get invoiceDate; InvoiceViewKind? get kind;/// of an invoice DispatchPay issued (<code>source</code> DISPATCH or ISSUED); empty otherwise
 List<InvoiceLineView>? get lines; String? get note; String? get number; int? get outstandingAmount; bool? get overdue; String? get reviewNote; InvoiceViewReviewStatus? get reviewStatus; InvoiceViewSource? get source; InvoiceViewStatus? get status; int? get taxAmount; int? get totalAmount;/// lines with a quantity and no price yet
 int? get unpricedLines; DateTime? get updatedAt; int? get version;
/// Create a copy of InvoiceView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceViewCopyWith<InvoiceView> get copyWith => _$InvoiceViewCopyWithImpl<InvoiceView>(this as InvoiceView, _$identity);

  /// Serializes this InvoiceView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceView&&(identical(other.adjustedAmount, adjustedAmount) || other.adjustedAmount == adjustedAmount)&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&const DeepCollectionEquality().equals(other.charges, charges)&&(identical(other.chargesAmount, chargesAmount) || other.chargesAmount == chargesAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.creditedAmount, creditedAmount) || other.creditedAmount == creditedAmount)&&const DeepCollectionEquality().equals(other.credits, credits)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&const DeepCollectionEquality().equals(other.dispatches, dispatches)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.goodsAmount, goodsAmount) || other.goodsAmount == goodsAmount)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.outstandingAmount, outstandingAmount) || other.outstandingAmount == outstandingAmount)&&(identical(other.overdue, overdue) || other.overdue == overdue)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.unpricedLines, unpricedLines) || other.unpricedLines == unpricedLines)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,adjustedAmount,allocatedAmount,const DeepCollectionEquality().hash(charges),chargesAmount,createdAt,createdByMembershipId,creditedAmount,const DeepCollectionEquality().hash(credits),customer,discountAmount,const DeepCollectionEquality().hash(dispatches),dueDate,goodsAmount,id,invoiceDate,kind,const DeepCollectionEquality().hash(lines),note,number,outstandingAmount,overdue,reviewNote,reviewStatus,source,status,taxAmount,totalAmount,unpricedLines,updatedAt,version]);

@override
String toString() {
  return 'InvoiceView(adjustedAmount: $adjustedAmount, allocatedAmount: $allocatedAmount, charges: $charges, chargesAmount: $chargesAmount, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, creditedAmount: $creditedAmount, credits: $credits, customer: $customer, discountAmount: $discountAmount, dispatches: $dispatches, dueDate: $dueDate, goodsAmount: $goodsAmount, id: $id, invoiceDate: $invoiceDate, kind: $kind, lines: $lines, note: $note, number: $number, outstandingAmount: $outstandingAmount, overdue: $overdue, reviewNote: $reviewNote, reviewStatus: $reviewStatus, source: $source, status: $status, taxAmount: $taxAmount, totalAmount: $totalAmount, unpricedLines: $unpricedLines, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class $InvoiceViewCopyWith<$Res>  {
  factory $InvoiceViewCopyWith(InvoiceView value, $Res Function(InvoiceView) _then) = _$InvoiceViewCopyWithImpl;
@useResult
$Res call({
 int? adjustedAmount, int? allocatedAmount, List<InvoiceChargeView>? charges, int? chargesAmount, DateTime? createdAt, String? createdByMembershipId, int? creditedAmount, List<CreditRef>? credits, InvoiceCustomerView? customer, int? discountAmount, List<DispatchLinkView>? dispatches, String? dueDate, int? goodsAmount, String? id, String? invoiceDate, InvoiceViewKind? kind, List<InvoiceLineView>? lines, String? note, String? number, int? outstandingAmount, bool? overdue, String? reviewNote, InvoiceViewReviewStatus? reviewStatus, InvoiceViewSource? source, InvoiceViewStatus? status, int? taxAmount, int? totalAmount, int? unpricedLines, DateTime? updatedAt, int? version
});


$InvoiceCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class _$InvoiceViewCopyWithImpl<$Res>
    implements $InvoiceViewCopyWith<$Res> {
  _$InvoiceViewCopyWithImpl(this._self, this._then);

  final InvoiceView _self;
  final $Res Function(InvoiceView) _then;

/// Create a copy of InvoiceView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? adjustedAmount = freezed,Object? allocatedAmount = freezed,Object? charges = freezed,Object? chargesAmount = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? creditedAmount = freezed,Object? credits = freezed,Object? customer = freezed,Object? discountAmount = freezed,Object? dispatches = freezed,Object? dueDate = freezed,Object? goodsAmount = freezed,Object? id = freezed,Object? invoiceDate = freezed,Object? kind = freezed,Object? lines = freezed,Object? note = freezed,Object? number = freezed,Object? outstandingAmount = freezed,Object? overdue = freezed,Object? reviewNote = freezed,Object? reviewStatus = freezed,Object? source = freezed,Object? status = freezed,Object? taxAmount = freezed,Object? totalAmount = freezed,Object? unpricedLines = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
adjustedAmount: freezed == adjustedAmount ? _self.adjustedAmount : adjustedAmount // ignore: cast_nullable_to_non_nullable
as int?,allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,charges: freezed == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as List<InvoiceChargeView>?,chargesAmount: freezed == chargesAmount ? _self.chargesAmount : chargesAmount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,creditedAmount: freezed == creditedAmount ? _self.creditedAmount : creditedAmount // ignore: cast_nullable_to_non_nullable
as int?,credits: freezed == credits ? _self.credits : credits // ignore: cast_nullable_to_non_nullable
as List<CreditRef>?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as InvoiceCustomerView?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,dispatches: freezed == dispatches ? _self.dispatches : dispatches // ignore: cast_nullable_to_non_nullable
as List<DispatchLinkView>?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,goodsAmount: freezed == goodsAmount ? _self.goodsAmount : goodsAmount // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceDate: freezed == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as InvoiceViewKind?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InvoiceLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,outstandingAmount: freezed == outstandingAmount ? _self.outstandingAmount : outstandingAmount // ignore: cast_nullable_to_non_nullable
as int?,overdue: freezed == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as bool?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewStatus: freezed == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as InvoiceViewReviewStatus?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as InvoiceViewSource?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InvoiceViewStatus?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,unpricedLines: freezed == unpricedLines ? _self.unpricedLines : unpricedLines // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of InvoiceView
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


/// Adds pattern-matching-related methods to [InvoiceView].
extension InvoiceViewPatterns on InvoiceView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceView value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceView value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? adjustedAmount,  int? allocatedAmount,  List<InvoiceChargeView>? charges,  int? chargesAmount,  DateTime? createdAt,  String? createdByMembershipId,  int? creditedAmount,  List<CreditRef>? credits,  InvoiceCustomerView? customer,  int? discountAmount,  List<DispatchLinkView>? dispatches,  String? dueDate,  int? goodsAmount,  String? id,  String? invoiceDate,  InvoiceViewKind? kind,  List<InvoiceLineView>? lines,  String? note,  String? number,  int? outstandingAmount,  bool? overdue,  String? reviewNote,  InvoiceViewReviewStatus? reviewStatus,  InvoiceViewSource? source,  InvoiceViewStatus? status,  int? taxAmount,  int? totalAmount,  int? unpricedLines,  DateTime? updatedAt,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvoiceView() when $default != null:
return $default(_that.adjustedAmount,_that.allocatedAmount,_that.charges,_that.chargesAmount,_that.createdAt,_that.createdByMembershipId,_that.creditedAmount,_that.credits,_that.customer,_that.discountAmount,_that.dispatches,_that.dueDate,_that.goodsAmount,_that.id,_that.invoiceDate,_that.kind,_that.lines,_that.note,_that.number,_that.outstandingAmount,_that.overdue,_that.reviewNote,_that.reviewStatus,_that.source,_that.status,_that.taxAmount,_that.totalAmount,_that.unpricedLines,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? adjustedAmount,  int? allocatedAmount,  List<InvoiceChargeView>? charges,  int? chargesAmount,  DateTime? createdAt,  String? createdByMembershipId,  int? creditedAmount,  List<CreditRef>? credits,  InvoiceCustomerView? customer,  int? discountAmount,  List<DispatchLinkView>? dispatches,  String? dueDate,  int? goodsAmount,  String? id,  String? invoiceDate,  InvoiceViewKind? kind,  List<InvoiceLineView>? lines,  String? note,  String? number,  int? outstandingAmount,  bool? overdue,  String? reviewNote,  InvoiceViewReviewStatus? reviewStatus,  InvoiceViewSource? source,  InvoiceViewStatus? status,  int? taxAmount,  int? totalAmount,  int? unpricedLines,  DateTime? updatedAt,  int? version)  $default,) {final _that = this;
switch (_that) {
case _InvoiceView():
return $default(_that.adjustedAmount,_that.allocatedAmount,_that.charges,_that.chargesAmount,_that.createdAt,_that.createdByMembershipId,_that.creditedAmount,_that.credits,_that.customer,_that.discountAmount,_that.dispatches,_that.dueDate,_that.goodsAmount,_that.id,_that.invoiceDate,_that.kind,_that.lines,_that.note,_that.number,_that.outstandingAmount,_that.overdue,_that.reviewNote,_that.reviewStatus,_that.source,_that.status,_that.taxAmount,_that.totalAmount,_that.unpricedLines,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? adjustedAmount,  int? allocatedAmount,  List<InvoiceChargeView>? charges,  int? chargesAmount,  DateTime? createdAt,  String? createdByMembershipId,  int? creditedAmount,  List<CreditRef>? credits,  InvoiceCustomerView? customer,  int? discountAmount,  List<DispatchLinkView>? dispatches,  String? dueDate,  int? goodsAmount,  String? id,  String? invoiceDate,  InvoiceViewKind? kind,  List<InvoiceLineView>? lines,  String? note,  String? number,  int? outstandingAmount,  bool? overdue,  String? reviewNote,  InvoiceViewReviewStatus? reviewStatus,  InvoiceViewSource? source,  InvoiceViewStatus? status,  int? taxAmount,  int? totalAmount,  int? unpricedLines,  DateTime? updatedAt,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _InvoiceView() when $default != null:
return $default(_that.adjustedAmount,_that.allocatedAmount,_that.charges,_that.chargesAmount,_that.createdAt,_that.createdByMembershipId,_that.creditedAmount,_that.credits,_that.customer,_that.discountAmount,_that.dispatches,_that.dueDate,_that.goodsAmount,_that.id,_that.invoiceDate,_that.kind,_that.lines,_that.note,_that.number,_that.outstandingAmount,_that.overdue,_that.reviewNote,_that.reviewStatus,_that.source,_that.status,_that.taxAmount,_that.totalAmount,_that.unpricedLines,_that.updatedAt,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvoiceView implements InvoiceView {
  const _InvoiceView({this.adjustedAmount, this.allocatedAmount, final  List<InvoiceChargeView>? charges, this.chargesAmount, this.createdAt, this.createdByMembershipId, this.creditedAmount, final  List<CreditRef>? credits, this.customer, this.discountAmount, final  List<DispatchLinkView>? dispatches, this.dueDate, this.goodsAmount, this.id, this.invoiceDate, this.kind, final  List<InvoiceLineView>? lines, this.note, this.number, this.outstandingAmount, this.overdue, this.reviewNote, this.reviewStatus, this.source, this.status, this.taxAmount, this.totalAmount, this.unpricedLines, this.updatedAt, this.version}): _charges = charges,_credits = credits,_dispatches = dispatches,_lines = lines;
  factory _InvoiceView.fromJson(Map<String, dynamic> json) => _$InvoiceViewFromJson(json);

@override final  int? adjustedAmount;
@override final  int? allocatedAmount;
 final  List<InvoiceChargeView>? _charges;
@override List<InvoiceChargeView>? get charges {
  final value = _charges;
  if (value == null) return null;
  if (_charges is EqualUnmodifiableListView) return _charges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? chargesAmount;
@override final  DateTime? createdAt;
@override final  String? createdByMembershipId;
@override final  int? creditedAmount;
 final  List<CreditRef>? _credits;
@override List<CreditRef>? get credits {
  final value = _credits;
  if (value == null) return null;
  if (_credits is EqualUnmodifiableListView) return _credits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  InvoiceCustomerView? customer;
@override final  int? discountAmount;
 final  List<DispatchLinkView>? _dispatches;
@override List<DispatchLinkView>? get dispatches {
  final value = _dispatches;
  if (value == null) return null;
  if (_dispatches is EqualUnmodifiableListView) return _dispatches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? dueDate;
@override final  int? goodsAmount;
@override final  String? id;
@override final  String? invoiceDate;
@override final  InvoiceViewKind? kind;
/// of an invoice DispatchPay issued (<code>source</code> DISPATCH or ISSUED); empty otherwise
 final  List<InvoiceLineView>? _lines;
/// of an invoice DispatchPay issued (<code>source</code> DISPATCH or ISSUED); empty otherwise
@override List<InvoiceLineView>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
@override final  String? number;
@override final  int? outstandingAmount;
@override final  bool? overdue;
@override final  String? reviewNote;
@override final  InvoiceViewReviewStatus? reviewStatus;
@override final  InvoiceViewSource? source;
@override final  InvoiceViewStatus? status;
@override final  int? taxAmount;
@override final  int? totalAmount;
/// lines with a quantity and no price yet
@override final  int? unpricedLines;
@override final  DateTime? updatedAt;
@override final  int? version;

/// Create a copy of InvoiceView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceViewCopyWith<_InvoiceView> get copyWith => __$InvoiceViewCopyWithImpl<_InvoiceView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceView&&(identical(other.adjustedAmount, adjustedAmount) || other.adjustedAmount == adjustedAmount)&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&const DeepCollectionEquality().equals(other._charges, _charges)&&(identical(other.chargesAmount, chargesAmount) || other.chargesAmount == chargesAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.creditedAmount, creditedAmount) || other.creditedAmount == creditedAmount)&&const DeepCollectionEquality().equals(other._credits, _credits)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&const DeepCollectionEquality().equals(other._dispatches, _dispatches)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.goodsAmount, goodsAmount) || other.goodsAmount == goodsAmount)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.outstandingAmount, outstandingAmount) || other.outstandingAmount == outstandingAmount)&&(identical(other.overdue, overdue) || other.overdue == overdue)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.unpricedLines, unpricedLines) || other.unpricedLines == unpricedLines)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,adjustedAmount,allocatedAmount,const DeepCollectionEquality().hash(_charges),chargesAmount,createdAt,createdByMembershipId,creditedAmount,const DeepCollectionEquality().hash(_credits),customer,discountAmount,const DeepCollectionEquality().hash(_dispatches),dueDate,goodsAmount,id,invoiceDate,kind,const DeepCollectionEquality().hash(_lines),note,number,outstandingAmount,overdue,reviewNote,reviewStatus,source,status,taxAmount,totalAmount,unpricedLines,updatedAt,version]);

@override
String toString() {
  return 'InvoiceView(adjustedAmount: $adjustedAmount, allocatedAmount: $allocatedAmount, charges: $charges, chargesAmount: $chargesAmount, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, creditedAmount: $creditedAmount, credits: $credits, customer: $customer, discountAmount: $discountAmount, dispatches: $dispatches, dueDate: $dueDate, goodsAmount: $goodsAmount, id: $id, invoiceDate: $invoiceDate, kind: $kind, lines: $lines, note: $note, number: $number, outstandingAmount: $outstandingAmount, overdue: $overdue, reviewNote: $reviewNote, reviewStatus: $reviewStatus, source: $source, status: $status, taxAmount: $taxAmount, totalAmount: $totalAmount, unpricedLines: $unpricedLines, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class _$InvoiceViewCopyWith<$Res> implements $InvoiceViewCopyWith<$Res> {
  factory _$InvoiceViewCopyWith(_InvoiceView value, $Res Function(_InvoiceView) _then) = __$InvoiceViewCopyWithImpl;
@override @useResult
$Res call({
 int? adjustedAmount, int? allocatedAmount, List<InvoiceChargeView>? charges, int? chargesAmount, DateTime? createdAt, String? createdByMembershipId, int? creditedAmount, List<CreditRef>? credits, InvoiceCustomerView? customer, int? discountAmount, List<DispatchLinkView>? dispatches, String? dueDate, int? goodsAmount, String? id, String? invoiceDate, InvoiceViewKind? kind, List<InvoiceLineView>? lines, String? note, String? number, int? outstandingAmount, bool? overdue, String? reviewNote, InvoiceViewReviewStatus? reviewStatus, InvoiceViewSource? source, InvoiceViewStatus? status, int? taxAmount, int? totalAmount, int? unpricedLines, DateTime? updatedAt, int? version
});


@override $InvoiceCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class __$InvoiceViewCopyWithImpl<$Res>
    implements _$InvoiceViewCopyWith<$Res> {
  __$InvoiceViewCopyWithImpl(this._self, this._then);

  final _InvoiceView _self;
  final $Res Function(_InvoiceView) _then;

/// Create a copy of InvoiceView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? adjustedAmount = freezed,Object? allocatedAmount = freezed,Object? charges = freezed,Object? chargesAmount = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? creditedAmount = freezed,Object? credits = freezed,Object? customer = freezed,Object? discountAmount = freezed,Object? dispatches = freezed,Object? dueDate = freezed,Object? goodsAmount = freezed,Object? id = freezed,Object? invoiceDate = freezed,Object? kind = freezed,Object? lines = freezed,Object? note = freezed,Object? number = freezed,Object? outstandingAmount = freezed,Object? overdue = freezed,Object? reviewNote = freezed,Object? reviewStatus = freezed,Object? source = freezed,Object? status = freezed,Object? taxAmount = freezed,Object? totalAmount = freezed,Object? unpricedLines = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_InvoiceView(
adjustedAmount: freezed == adjustedAmount ? _self.adjustedAmount : adjustedAmount // ignore: cast_nullable_to_non_nullable
as int?,allocatedAmount: freezed == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as int?,charges: freezed == charges ? _self._charges : charges // ignore: cast_nullable_to_non_nullable
as List<InvoiceChargeView>?,chargesAmount: freezed == chargesAmount ? _self.chargesAmount : chargesAmount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,creditedAmount: freezed == creditedAmount ? _self.creditedAmount : creditedAmount // ignore: cast_nullable_to_non_nullable
as int?,credits: freezed == credits ? _self._credits : credits // ignore: cast_nullable_to_non_nullable
as List<CreditRef>?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as InvoiceCustomerView?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,dispatches: freezed == dispatches ? _self._dispatches : dispatches // ignore: cast_nullable_to_non_nullable
as List<DispatchLinkView>?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,goodsAmount: freezed == goodsAmount ? _self.goodsAmount : goodsAmount // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceDate: freezed == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as InvoiceViewKind?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<InvoiceLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,outstandingAmount: freezed == outstandingAmount ? _self.outstandingAmount : outstandingAmount // ignore: cast_nullable_to_non_nullable
as int?,overdue: freezed == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as bool?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewStatus: freezed == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as InvoiceViewReviewStatus?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as InvoiceViewSource?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InvoiceViewStatus?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,unpricedLines: freezed == unpricedLines ? _self.unpricedLines : unpricedLines // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of InvoiceView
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
