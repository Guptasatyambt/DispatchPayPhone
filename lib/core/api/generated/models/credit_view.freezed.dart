// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditView {

 int? get amount; DateTime? get createdAt; String? get createdByMembershipId; CreditCustomerView? get customer; String? get date; DateTime? get decidedAt; String? get decidedByMembershipId; String? get decisionNote; String? get id;/// <code>null</code> for a credit note on account
 String? get invoiceId; String? get invoiceNumber; CreditViewKind? get kind;/// the returned goods of a <code>RETURN</code> credit note; empty otherwise
 List<CreditLineView>? get lines; String? get note; String? get number; String? get returnId;/// <code>MANUAL</code>, or <code>RETURN</code> for a credit note built from an inspected return
 String? get source; CreditViewStatus? get status; String? get type; int? get version;
/// Create a copy of CreditView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditViewCopyWith<CreditView> get copyWith => _$CreditViewCopyWithImpl<CreditView>(this as CreditView, _$identity);

  /// Serializes this CreditView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.date, date) || other.date == date)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decidedByMembershipId, decidedByMembershipId) || other.decidedByMembershipId == decidedByMembershipId)&&(identical(other.decisionNote, decisionNote) || other.decisionNote == decisionNote)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.returnId, returnId) || other.returnId == returnId)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,amount,createdAt,createdByMembershipId,customer,date,decidedAt,decidedByMembershipId,decisionNote,id,invoiceId,invoiceNumber,kind,const DeepCollectionEquality().hash(lines),note,number,returnId,source,status,type,version]);

@override
String toString() {
  return 'CreditView(amount: $amount, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, customer: $customer, date: $date, decidedAt: $decidedAt, decidedByMembershipId: $decidedByMembershipId, decisionNote: $decisionNote, id: $id, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber, kind: $kind, lines: $lines, note: $note, number: $number, returnId: $returnId, source: $source, status: $status, type: $type, version: $version)';
}


}

/// @nodoc
abstract mixin class $CreditViewCopyWith<$Res>  {
  factory $CreditViewCopyWith(CreditView value, $Res Function(CreditView) _then) = _$CreditViewCopyWithImpl;
@useResult
$Res call({
 int? amount, DateTime? createdAt, String? createdByMembershipId, CreditCustomerView? customer, String? date, DateTime? decidedAt, String? decidedByMembershipId, String? decisionNote, String? id, String? invoiceId, String? invoiceNumber, CreditViewKind? kind, List<CreditLineView>? lines, String? note, String? number, String? returnId, String? source, CreditViewStatus? status, String? type, int? version
});


$CreditCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class _$CreditViewCopyWithImpl<$Res>
    implements $CreditViewCopyWith<$Res> {
  _$CreditViewCopyWithImpl(this._self, this._then);

  final CreditView _self;
  final $Res Function(CreditView) _then;

/// Create a copy of CreditView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? customer = freezed,Object? date = freezed,Object? decidedAt = freezed,Object? decidedByMembershipId = freezed,Object? decisionNote = freezed,Object? id = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,Object? kind = freezed,Object? lines = freezed,Object? note = freezed,Object? number = freezed,Object? returnId = freezed,Object? source = freezed,Object? status = freezed,Object? type = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as CreditCustomerView?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedByMembershipId: freezed == decidedByMembershipId ? _self.decidedByMembershipId : decidedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,decisionNote: freezed == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CreditViewKind?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<CreditLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,returnId: freezed == returnId ? _self.returnId : returnId // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CreditViewStatus?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CreditView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreditCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $CreditCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreditView].
extension CreditViewPatterns on CreditView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditView value)  $default,){
final _that = this;
switch (_that) {
case _CreditView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditView value)?  $default,){
final _that = this;
switch (_that) {
case _CreditView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  DateTime? createdAt,  String? createdByMembershipId,  CreditCustomerView? customer,  String? date,  DateTime? decidedAt,  String? decidedByMembershipId,  String? decisionNote,  String? id,  String? invoiceId,  String? invoiceNumber,  CreditViewKind? kind,  List<CreditLineView>? lines,  String? note,  String? number,  String? returnId,  String? source,  CreditViewStatus? status,  String? type,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditView() when $default != null:
return $default(_that.amount,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.date,_that.decidedAt,_that.decidedByMembershipId,_that.decisionNote,_that.id,_that.invoiceId,_that.invoiceNumber,_that.kind,_that.lines,_that.note,_that.number,_that.returnId,_that.source,_that.status,_that.type,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  DateTime? createdAt,  String? createdByMembershipId,  CreditCustomerView? customer,  String? date,  DateTime? decidedAt,  String? decidedByMembershipId,  String? decisionNote,  String? id,  String? invoiceId,  String? invoiceNumber,  CreditViewKind? kind,  List<CreditLineView>? lines,  String? note,  String? number,  String? returnId,  String? source,  CreditViewStatus? status,  String? type,  int? version)  $default,) {final _that = this;
switch (_that) {
case _CreditView():
return $default(_that.amount,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.date,_that.decidedAt,_that.decidedByMembershipId,_that.decisionNote,_that.id,_that.invoiceId,_that.invoiceNumber,_that.kind,_that.lines,_that.note,_that.number,_that.returnId,_that.source,_that.status,_that.type,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  DateTime? createdAt,  String? createdByMembershipId,  CreditCustomerView? customer,  String? date,  DateTime? decidedAt,  String? decidedByMembershipId,  String? decisionNote,  String? id,  String? invoiceId,  String? invoiceNumber,  CreditViewKind? kind,  List<CreditLineView>? lines,  String? note,  String? number,  String? returnId,  String? source,  CreditViewStatus? status,  String? type,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _CreditView() when $default != null:
return $default(_that.amount,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.date,_that.decidedAt,_that.decidedByMembershipId,_that.decisionNote,_that.id,_that.invoiceId,_that.invoiceNumber,_that.kind,_that.lines,_that.note,_that.number,_that.returnId,_that.source,_that.status,_that.type,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditView implements CreditView {
  const _CreditView({this.amount, this.createdAt, this.createdByMembershipId, this.customer, this.date, this.decidedAt, this.decidedByMembershipId, this.decisionNote, this.id, this.invoiceId, this.invoiceNumber, this.kind, final  List<CreditLineView>? lines, this.note, this.number, this.returnId, this.source, this.status, this.type, this.version}): _lines = lines;
  factory _CreditView.fromJson(Map<String, dynamic> json) => _$CreditViewFromJson(json);

@override final  int? amount;
@override final  DateTime? createdAt;
@override final  String? createdByMembershipId;
@override final  CreditCustomerView? customer;
@override final  String? date;
@override final  DateTime? decidedAt;
@override final  String? decidedByMembershipId;
@override final  String? decisionNote;
@override final  String? id;
/// <code>null</code> for a credit note on account
@override final  String? invoiceId;
@override final  String? invoiceNumber;
@override final  CreditViewKind? kind;
/// the returned goods of a <code>RETURN</code> credit note; empty otherwise
 final  List<CreditLineView>? _lines;
/// the returned goods of a <code>RETURN</code> credit note; empty otherwise
@override List<CreditLineView>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
@override final  String? number;
@override final  String? returnId;
/// <code>MANUAL</code>, or <code>RETURN</code> for a credit note built from an inspected return
@override final  String? source;
@override final  CreditViewStatus? status;
@override final  String? type;
@override final  int? version;

/// Create a copy of CreditView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditViewCopyWith<_CreditView> get copyWith => __$CreditViewCopyWithImpl<_CreditView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditView&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.date, date) || other.date == date)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decidedByMembershipId, decidedByMembershipId) || other.decidedByMembershipId == decidedByMembershipId)&&(identical(other.decisionNote, decisionNote) || other.decisionNote == decisionNote)&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.returnId, returnId) || other.returnId == returnId)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,amount,createdAt,createdByMembershipId,customer,date,decidedAt,decidedByMembershipId,decisionNote,id,invoiceId,invoiceNumber,kind,const DeepCollectionEquality().hash(_lines),note,number,returnId,source,status,type,version]);

@override
String toString() {
  return 'CreditView(amount: $amount, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, customer: $customer, date: $date, decidedAt: $decidedAt, decidedByMembershipId: $decidedByMembershipId, decisionNote: $decisionNote, id: $id, invoiceId: $invoiceId, invoiceNumber: $invoiceNumber, kind: $kind, lines: $lines, note: $note, number: $number, returnId: $returnId, source: $source, status: $status, type: $type, version: $version)';
}


}

/// @nodoc
abstract mixin class _$CreditViewCopyWith<$Res> implements $CreditViewCopyWith<$Res> {
  factory _$CreditViewCopyWith(_CreditView value, $Res Function(_CreditView) _then) = __$CreditViewCopyWithImpl;
@override @useResult
$Res call({
 int? amount, DateTime? createdAt, String? createdByMembershipId, CreditCustomerView? customer, String? date, DateTime? decidedAt, String? decidedByMembershipId, String? decisionNote, String? id, String? invoiceId, String? invoiceNumber, CreditViewKind? kind, List<CreditLineView>? lines, String? note, String? number, String? returnId, String? source, CreditViewStatus? status, String? type, int? version
});


@override $CreditCustomerViewCopyWith<$Res>? get customer;

}
/// @nodoc
class __$CreditViewCopyWithImpl<$Res>
    implements _$CreditViewCopyWith<$Res> {
  __$CreditViewCopyWithImpl(this._self, this._then);

  final _CreditView _self;
  final $Res Function(_CreditView) _then;

/// Create a copy of CreditView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? customer = freezed,Object? date = freezed,Object? decidedAt = freezed,Object? decidedByMembershipId = freezed,Object? decisionNote = freezed,Object? id = freezed,Object? invoiceId = freezed,Object? invoiceNumber = freezed,Object? kind = freezed,Object? lines = freezed,Object? note = freezed,Object? number = freezed,Object? returnId = freezed,Object? source = freezed,Object? status = freezed,Object? type = freezed,Object? version = freezed,}) {
  return _then(_CreditView(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as CreditCustomerView?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedByMembershipId: freezed == decidedByMembershipId ? _self.decidedByMembershipId : decidedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,decisionNote: freezed == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CreditViewKind?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<CreditLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,returnId: freezed == returnId ? _self.returnId : returnId // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CreditViewStatus?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CreditView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreditCustomerViewCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $CreditCustomerViewCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
