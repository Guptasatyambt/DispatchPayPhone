// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderView {

 List<OrderCancellationView>? get cancellations; List<OrderChargeView>? get charges; DateTime? get confirmedAt; String? get confirmedByMembershipId; DateTime? get createdAt; String? get createdByMembershipId; OrderCustomerRef? get customer; List<OrderDispatchRef>? get dispatches; String? get godownId; String? get godownName; String? get id; List<OrderLineView>? get lines; String? get note;/// assigned at confirmation
 String? get number; String? get promisedDate; String? get requestedDate;/// the latest committed revision, 0 for a draft
 int? get revision; OrderViewStatus? get status;/// <code>null</code> while a draft line has no price
 Totals? get totals; DateTime? get updatedAt; String? get updatedByMembershipId; int? get version;
/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderViewCopyWith<OrderView> get copyWith => _$OrderViewCopyWithImpl<OrderView>(this as OrderView, _$identity);

  /// Serializes this OrderView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderView&&const DeepCollectionEquality().equals(other.cancellations, cancellations)&&const DeepCollectionEquality().equals(other.charges, charges)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.confirmedByMembershipId, confirmedByMembershipId) || other.confirmedByMembershipId == confirmedByMembershipId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.customer, customer) || other.customer == customer)&&const DeepCollectionEquality().equals(other.dispatches, dispatches)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.promisedDate, promisedDate) || other.promisedDate == promisedDate)&&(identical(other.requestedDate, requestedDate) || other.requestedDate == requestedDate)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.status, status) || other.status == status)&&(identical(other.totals, totals) || other.totals == totals)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedByMembershipId, updatedByMembershipId) || other.updatedByMembershipId == updatedByMembershipId)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(cancellations),const DeepCollectionEquality().hash(charges),confirmedAt,confirmedByMembershipId,createdAt,createdByMembershipId,customer,const DeepCollectionEquality().hash(dispatches),godownId,godownName,id,const DeepCollectionEquality().hash(lines),note,number,promisedDate,requestedDate,revision,status,totals,updatedAt,updatedByMembershipId,version]);

@override
String toString() {
  return 'OrderView(cancellations: $cancellations, charges: $charges, confirmedAt: $confirmedAt, confirmedByMembershipId: $confirmedByMembershipId, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, customer: $customer, dispatches: $dispatches, godownId: $godownId, godownName: $godownName, id: $id, lines: $lines, note: $note, number: $number, promisedDate: $promisedDate, requestedDate: $requestedDate, revision: $revision, status: $status, totals: $totals, updatedAt: $updatedAt, updatedByMembershipId: $updatedByMembershipId, version: $version)';
}


}

/// @nodoc
abstract mixin class $OrderViewCopyWith<$Res>  {
  factory $OrderViewCopyWith(OrderView value, $Res Function(OrderView) _then) = _$OrderViewCopyWithImpl;
@useResult
$Res call({
 List<OrderCancellationView>? cancellations, List<OrderChargeView>? charges, DateTime? confirmedAt, String? confirmedByMembershipId, DateTime? createdAt, String? createdByMembershipId, OrderCustomerRef? customer, List<OrderDispatchRef>? dispatches, String? godownId, String? godownName, String? id, List<OrderLineView>? lines, String? note, String? number, String? promisedDate, String? requestedDate, int? revision, OrderViewStatus? status, Totals? totals, DateTime? updatedAt, String? updatedByMembershipId, int? version
});


$OrderCustomerRefCopyWith<$Res>? get customer;$TotalsCopyWith<$Res>? get totals;

}
/// @nodoc
class _$OrderViewCopyWithImpl<$Res>
    implements $OrderViewCopyWith<$Res> {
  _$OrderViewCopyWithImpl(this._self, this._then);

  final OrderView _self;
  final $Res Function(OrderView) _then;

/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cancellations = freezed,Object? charges = freezed,Object? confirmedAt = freezed,Object? confirmedByMembershipId = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? customer = freezed,Object? dispatches = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? number = freezed,Object? promisedDate = freezed,Object? requestedDate = freezed,Object? revision = freezed,Object? status = freezed,Object? totals = freezed,Object? updatedAt = freezed,Object? updatedByMembershipId = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
cancellations: freezed == cancellations ? _self.cancellations : cancellations // ignore: cast_nullable_to_non_nullable
as List<OrderCancellationView>?,charges: freezed == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as List<OrderChargeView>?,confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,confirmedByMembershipId: freezed == confirmedByMembershipId ? _self.confirmedByMembershipId : confirmedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as OrderCustomerRef?,dispatches: freezed == dispatches ? _self.dispatches : dispatches // ignore: cast_nullable_to_non_nullable
as List<OrderDispatchRef>?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<OrderLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,promisedDate: freezed == promisedDate ? _self.promisedDate : promisedDate // ignore: cast_nullable_to_non_nullable
as String?,requestedDate: freezed == requestedDate ? _self.requestedDate : requestedDate // ignore: cast_nullable_to_non_nullable
as String?,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderViewStatus?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as Totals?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedByMembershipId: freezed == updatedByMembershipId ? _self.updatedByMembershipId : updatedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCustomerRefCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $OrderCustomerRefCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
    return null;
  }

  return $TotalsCopyWith<$Res>(_self.totals!, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderView].
extension OrderViewPatterns on OrderView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderView value)  $default,){
final _that = this;
switch (_that) {
case _OrderView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderView value)?  $default,){
final _that = this;
switch (_that) {
case _OrderView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<OrderCancellationView>? cancellations,  List<OrderChargeView>? charges,  DateTime? confirmedAt,  String? confirmedByMembershipId,  DateTime? createdAt,  String? createdByMembershipId,  OrderCustomerRef? customer,  List<OrderDispatchRef>? dispatches,  String? godownId,  String? godownName,  String? id,  List<OrderLineView>? lines,  String? note,  String? number,  String? promisedDate,  String? requestedDate,  int? revision,  OrderViewStatus? status,  Totals? totals,  DateTime? updatedAt,  String? updatedByMembershipId,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderView() when $default != null:
return $default(_that.cancellations,_that.charges,_that.confirmedAt,_that.confirmedByMembershipId,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.dispatches,_that.godownId,_that.godownName,_that.id,_that.lines,_that.note,_that.number,_that.promisedDate,_that.requestedDate,_that.revision,_that.status,_that.totals,_that.updatedAt,_that.updatedByMembershipId,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<OrderCancellationView>? cancellations,  List<OrderChargeView>? charges,  DateTime? confirmedAt,  String? confirmedByMembershipId,  DateTime? createdAt,  String? createdByMembershipId,  OrderCustomerRef? customer,  List<OrderDispatchRef>? dispatches,  String? godownId,  String? godownName,  String? id,  List<OrderLineView>? lines,  String? note,  String? number,  String? promisedDate,  String? requestedDate,  int? revision,  OrderViewStatus? status,  Totals? totals,  DateTime? updatedAt,  String? updatedByMembershipId,  int? version)  $default,) {final _that = this;
switch (_that) {
case _OrderView():
return $default(_that.cancellations,_that.charges,_that.confirmedAt,_that.confirmedByMembershipId,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.dispatches,_that.godownId,_that.godownName,_that.id,_that.lines,_that.note,_that.number,_that.promisedDate,_that.requestedDate,_that.revision,_that.status,_that.totals,_that.updatedAt,_that.updatedByMembershipId,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<OrderCancellationView>? cancellations,  List<OrderChargeView>? charges,  DateTime? confirmedAt,  String? confirmedByMembershipId,  DateTime? createdAt,  String? createdByMembershipId,  OrderCustomerRef? customer,  List<OrderDispatchRef>? dispatches,  String? godownId,  String? godownName,  String? id,  List<OrderLineView>? lines,  String? note,  String? number,  String? promisedDate,  String? requestedDate,  int? revision,  OrderViewStatus? status,  Totals? totals,  DateTime? updatedAt,  String? updatedByMembershipId,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _OrderView() when $default != null:
return $default(_that.cancellations,_that.charges,_that.confirmedAt,_that.confirmedByMembershipId,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.dispatches,_that.godownId,_that.godownName,_that.id,_that.lines,_that.note,_that.number,_that.promisedDate,_that.requestedDate,_that.revision,_that.status,_that.totals,_that.updatedAt,_that.updatedByMembershipId,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderView implements OrderView {
  const _OrderView({final  List<OrderCancellationView>? cancellations, final  List<OrderChargeView>? charges, this.confirmedAt, this.confirmedByMembershipId, this.createdAt, this.createdByMembershipId, this.customer, final  List<OrderDispatchRef>? dispatches, this.godownId, this.godownName, this.id, final  List<OrderLineView>? lines, this.note, this.number, this.promisedDate, this.requestedDate, this.revision, this.status, this.totals, this.updatedAt, this.updatedByMembershipId, this.version}): _cancellations = cancellations,_charges = charges,_dispatches = dispatches,_lines = lines;
  factory _OrderView.fromJson(Map<String, dynamic> json) => _$OrderViewFromJson(json);

 final  List<OrderCancellationView>? _cancellations;
@override List<OrderCancellationView>? get cancellations {
  final value = _cancellations;
  if (value == null) return null;
  if (_cancellations is EqualUnmodifiableListView) return _cancellations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<OrderChargeView>? _charges;
@override List<OrderChargeView>? get charges {
  final value = _charges;
  if (value == null) return null;
  if (_charges is EqualUnmodifiableListView) return _charges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  DateTime? confirmedAt;
@override final  String? confirmedByMembershipId;
@override final  DateTime? createdAt;
@override final  String? createdByMembershipId;
@override final  OrderCustomerRef? customer;
 final  List<OrderDispatchRef>? _dispatches;
@override List<OrderDispatchRef>? get dispatches {
  final value = _dispatches;
  if (value == null) return null;
  if (_dispatches is EqualUnmodifiableListView) return _dispatches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? godownId;
@override final  String? godownName;
@override final  String? id;
 final  List<OrderLineView>? _lines;
@override List<OrderLineView>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
/// assigned at confirmation
@override final  String? number;
@override final  String? promisedDate;
@override final  String? requestedDate;
/// the latest committed revision, 0 for a draft
@override final  int? revision;
@override final  OrderViewStatus? status;
/// <code>null</code> while a draft line has no price
@override final  Totals? totals;
@override final  DateTime? updatedAt;
@override final  String? updatedByMembershipId;
@override final  int? version;

/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderViewCopyWith<_OrderView> get copyWith => __$OrderViewCopyWithImpl<_OrderView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderView&&const DeepCollectionEquality().equals(other._cancellations, _cancellations)&&const DeepCollectionEquality().equals(other._charges, _charges)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.confirmedByMembershipId, confirmedByMembershipId) || other.confirmedByMembershipId == confirmedByMembershipId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.customer, customer) || other.customer == customer)&&const DeepCollectionEquality().equals(other._dispatches, _dispatches)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.promisedDate, promisedDate) || other.promisedDate == promisedDate)&&(identical(other.requestedDate, requestedDate) || other.requestedDate == requestedDate)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.status, status) || other.status == status)&&(identical(other.totals, totals) || other.totals == totals)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedByMembershipId, updatedByMembershipId) || other.updatedByMembershipId == updatedByMembershipId)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_cancellations),const DeepCollectionEquality().hash(_charges),confirmedAt,confirmedByMembershipId,createdAt,createdByMembershipId,customer,const DeepCollectionEquality().hash(_dispatches),godownId,godownName,id,const DeepCollectionEquality().hash(_lines),note,number,promisedDate,requestedDate,revision,status,totals,updatedAt,updatedByMembershipId,version]);

@override
String toString() {
  return 'OrderView(cancellations: $cancellations, charges: $charges, confirmedAt: $confirmedAt, confirmedByMembershipId: $confirmedByMembershipId, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, customer: $customer, dispatches: $dispatches, godownId: $godownId, godownName: $godownName, id: $id, lines: $lines, note: $note, number: $number, promisedDate: $promisedDate, requestedDate: $requestedDate, revision: $revision, status: $status, totals: $totals, updatedAt: $updatedAt, updatedByMembershipId: $updatedByMembershipId, version: $version)';
}


}

/// @nodoc
abstract mixin class _$OrderViewCopyWith<$Res> implements $OrderViewCopyWith<$Res> {
  factory _$OrderViewCopyWith(_OrderView value, $Res Function(_OrderView) _then) = __$OrderViewCopyWithImpl;
@override @useResult
$Res call({
 List<OrderCancellationView>? cancellations, List<OrderChargeView>? charges, DateTime? confirmedAt, String? confirmedByMembershipId, DateTime? createdAt, String? createdByMembershipId, OrderCustomerRef? customer, List<OrderDispatchRef>? dispatches, String? godownId, String? godownName, String? id, List<OrderLineView>? lines, String? note, String? number, String? promisedDate, String? requestedDate, int? revision, OrderViewStatus? status, Totals? totals, DateTime? updatedAt, String? updatedByMembershipId, int? version
});


@override $OrderCustomerRefCopyWith<$Res>? get customer;@override $TotalsCopyWith<$Res>? get totals;

}
/// @nodoc
class __$OrderViewCopyWithImpl<$Res>
    implements _$OrderViewCopyWith<$Res> {
  __$OrderViewCopyWithImpl(this._self, this._then);

  final _OrderView _self;
  final $Res Function(_OrderView) _then;

/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cancellations = freezed,Object? charges = freezed,Object? confirmedAt = freezed,Object? confirmedByMembershipId = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? customer = freezed,Object? dispatches = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? number = freezed,Object? promisedDate = freezed,Object? requestedDate = freezed,Object? revision = freezed,Object? status = freezed,Object? totals = freezed,Object? updatedAt = freezed,Object? updatedByMembershipId = freezed,Object? version = freezed,}) {
  return _then(_OrderView(
cancellations: freezed == cancellations ? _self._cancellations : cancellations // ignore: cast_nullable_to_non_nullable
as List<OrderCancellationView>?,charges: freezed == charges ? _self._charges : charges // ignore: cast_nullable_to_non_nullable
as List<OrderChargeView>?,confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,confirmedByMembershipId: freezed == confirmedByMembershipId ? _self.confirmedByMembershipId : confirmedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as OrderCustomerRef?,dispatches: freezed == dispatches ? _self._dispatches : dispatches // ignore: cast_nullable_to_non_nullable
as List<OrderDispatchRef>?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<OrderLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,promisedDate: freezed == promisedDate ? _self.promisedDate : promisedDate // ignore: cast_nullable_to_non_nullable
as String?,requestedDate: freezed == requestedDate ? _self.requestedDate : requestedDate // ignore: cast_nullable_to_non_nullable
as String?,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderViewStatus?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as Totals?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedByMembershipId: freezed == updatedByMembershipId ? _self.updatedByMembershipId : updatedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCustomerRefCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $OrderCustomerRefCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
    return null;
  }

  return $TotalsCopyWith<$Res>(_self.totals!, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}

// dart format on
