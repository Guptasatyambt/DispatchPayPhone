// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchView {

 DispatchCancellationView? get cancellation; DateTime? get confirmedAt; String? get confirmedByMembershipId; DateTime? get createdAt; String? get createdByMembershipId; DispatchCustomerRef? get customer;/// the business date goods left; the confirmation date unless set (calendar date, yyyy-MM-dd)
 String? get dispatchDate; String? get driverName; String? get driverPhone; String? get godownId; String? get godownName;/// who did what to the dispatch, oldest first
 List<AuditSummary>? get history; String? get id; List<DispatchLineView>? get lines; String? get note;/// assigned at confirmation
 String? get number; String? get orderId; String? get orderNumber; List<ReturnRef>? get returns; List<ReversalView>? get reversals;/// when a confirmed dispatch stops being reversible; <code>null</code> without a window
 DateTime? get reversibleUntil; DispatchViewStatus? get status; String? get transportReference; DateTime? get updatedAt; String? get updatedByMembershipId; String? get vehicleNumber; int? get version;/// batches that expired or expire soon: on a draft as of today, once confirmed as.
///                         of the dispatch date.
 List<DispatchExpiryWarning>? get warnings;
/// Create a copy of DispatchView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchViewCopyWith<DispatchView> get copyWith => _$DispatchViewCopyWithImpl<DispatchView>(this as DispatchView, _$identity);

  /// Serializes this DispatchView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchView&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.confirmedByMembershipId, confirmedByMembershipId) || other.confirmedByMembershipId == confirmedByMembershipId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.dispatchDate, dispatchDate) || other.dispatchDate == dispatchDate)&&(identical(other.driverName, driverName) || other.driverName == driverName)&&(identical(other.driverPhone, driverPhone) || other.driverPhone == driverPhone)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&const DeepCollectionEquality().equals(other.history, history)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&const DeepCollectionEquality().equals(other.returns, returns)&&const DeepCollectionEquality().equals(other.reversals, reversals)&&(identical(other.reversibleUntil, reversibleUntil) || other.reversibleUntil == reversibleUntil)&&(identical(other.status, status) || other.status == status)&&(identical(other.transportReference, transportReference) || other.transportReference == transportReference)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedByMembershipId, updatedByMembershipId) || other.updatedByMembershipId == updatedByMembershipId)&&(identical(other.vehicleNumber, vehicleNumber) || other.vehicleNumber == vehicleNumber)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.warnings, warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,cancellation,confirmedAt,confirmedByMembershipId,createdAt,createdByMembershipId,customer,dispatchDate,driverName,driverPhone,godownId,godownName,const DeepCollectionEquality().hash(history),id,const DeepCollectionEquality().hash(lines),note,number,orderId,orderNumber,const DeepCollectionEquality().hash(returns),const DeepCollectionEquality().hash(reversals),reversibleUntil,status,transportReference,updatedAt,updatedByMembershipId,vehicleNumber,version,const DeepCollectionEquality().hash(warnings)]);

@override
String toString() {
  return 'DispatchView(cancellation: $cancellation, confirmedAt: $confirmedAt, confirmedByMembershipId: $confirmedByMembershipId, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, customer: $customer, dispatchDate: $dispatchDate, driverName: $driverName, driverPhone: $driverPhone, godownId: $godownId, godownName: $godownName, history: $history, id: $id, lines: $lines, note: $note, number: $number, orderId: $orderId, orderNumber: $orderNumber, returns: $returns, reversals: $reversals, reversibleUntil: $reversibleUntil, status: $status, transportReference: $transportReference, updatedAt: $updatedAt, updatedByMembershipId: $updatedByMembershipId, vehicleNumber: $vehicleNumber, version: $version, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class $DispatchViewCopyWith<$Res>  {
  factory $DispatchViewCopyWith(DispatchView value, $Res Function(DispatchView) _then) = _$DispatchViewCopyWithImpl;
@useResult
$Res call({
 DispatchCancellationView? cancellation, DateTime? confirmedAt, String? confirmedByMembershipId, DateTime? createdAt, String? createdByMembershipId, DispatchCustomerRef? customer, String? dispatchDate, String? driverName, String? driverPhone, String? godownId, String? godownName, List<AuditSummary>? history, String? id, List<DispatchLineView>? lines, String? note, String? number, String? orderId, String? orderNumber, List<ReturnRef>? returns, List<ReversalView>? reversals, DateTime? reversibleUntil, DispatchViewStatus? status, String? transportReference, DateTime? updatedAt, String? updatedByMembershipId, String? vehicleNumber, int? version, List<DispatchExpiryWarning>? warnings
});


$DispatchCancellationViewCopyWith<$Res>? get cancellation;$DispatchCustomerRefCopyWith<$Res>? get customer;

}
/// @nodoc
class _$DispatchViewCopyWithImpl<$Res>
    implements $DispatchViewCopyWith<$Res> {
  _$DispatchViewCopyWithImpl(this._self, this._then);

  final DispatchView _self;
  final $Res Function(DispatchView) _then;

/// Create a copy of DispatchView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cancellation = freezed,Object? confirmedAt = freezed,Object? confirmedByMembershipId = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? customer = freezed,Object? dispatchDate = freezed,Object? driverName = freezed,Object? driverPhone = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? history = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? number = freezed,Object? orderId = freezed,Object? orderNumber = freezed,Object? returns = freezed,Object? reversals = freezed,Object? reversibleUntil = freezed,Object? status = freezed,Object? transportReference = freezed,Object? updatedAt = freezed,Object? updatedByMembershipId = freezed,Object? vehicleNumber = freezed,Object? version = freezed,Object? warnings = freezed,}) {
  return _then(_self.copyWith(
cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as DispatchCancellationView?,confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,confirmedByMembershipId: freezed == confirmedByMembershipId ? _self.confirmedByMembershipId : confirmedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as DispatchCustomerRef?,dispatchDate: freezed == dispatchDate ? _self.dispatchDate : dispatchDate // ignore: cast_nullable_to_non_nullable
as String?,driverName: freezed == driverName ? _self.driverName : driverName // ignore: cast_nullable_to_non_nullable
as String?,driverPhone: freezed == driverPhone ? _self.driverPhone : driverPhone // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,history: freezed == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<AuditSummary>?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<DispatchLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,orderNumber: freezed == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String?,returns: freezed == returns ? _self.returns : returns // ignore: cast_nullable_to_non_nullable
as List<ReturnRef>?,reversals: freezed == reversals ? _self.reversals : reversals // ignore: cast_nullable_to_non_nullable
as List<ReversalView>?,reversibleUntil: freezed == reversibleUntil ? _self.reversibleUntil : reversibleUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DispatchViewStatus?,transportReference: freezed == transportReference ? _self.transportReference : transportReference // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedByMembershipId: freezed == updatedByMembershipId ? _self.updatedByMembershipId : updatedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,vehicleNumber: freezed == vehicleNumber ? _self.vehicleNumber : vehicleNumber // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,warnings: freezed == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<DispatchExpiryWarning>?,
  ));
}
/// Create a copy of DispatchView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DispatchCancellationViewCopyWith<$Res>? get cancellation {
    if (_self.cancellation == null) {
    return null;
  }

  return $DispatchCancellationViewCopyWith<$Res>(_self.cancellation!, (value) {
    return _then(_self.copyWith(cancellation: value));
  });
}/// Create a copy of DispatchView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DispatchCustomerRefCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $DispatchCustomerRefCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [DispatchView].
extension DispatchViewPatterns on DispatchView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchView value)  $default,){
final _that = this;
switch (_that) {
case _DispatchView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchView value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DispatchCancellationView? cancellation,  DateTime? confirmedAt,  String? confirmedByMembershipId,  DateTime? createdAt,  String? createdByMembershipId,  DispatchCustomerRef? customer,  String? dispatchDate,  String? driverName,  String? driverPhone,  String? godownId,  String? godownName,  List<AuditSummary>? history,  String? id,  List<DispatchLineView>? lines,  String? note,  String? number,  String? orderId,  String? orderNumber,  List<ReturnRef>? returns,  List<ReversalView>? reversals,  DateTime? reversibleUntil,  DispatchViewStatus? status,  String? transportReference,  DateTime? updatedAt,  String? updatedByMembershipId,  String? vehicleNumber,  int? version,  List<DispatchExpiryWarning>? warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchView() when $default != null:
return $default(_that.cancellation,_that.confirmedAt,_that.confirmedByMembershipId,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.dispatchDate,_that.driverName,_that.driverPhone,_that.godownId,_that.godownName,_that.history,_that.id,_that.lines,_that.note,_that.number,_that.orderId,_that.orderNumber,_that.returns,_that.reversals,_that.reversibleUntil,_that.status,_that.transportReference,_that.updatedAt,_that.updatedByMembershipId,_that.vehicleNumber,_that.version,_that.warnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DispatchCancellationView? cancellation,  DateTime? confirmedAt,  String? confirmedByMembershipId,  DateTime? createdAt,  String? createdByMembershipId,  DispatchCustomerRef? customer,  String? dispatchDate,  String? driverName,  String? driverPhone,  String? godownId,  String? godownName,  List<AuditSummary>? history,  String? id,  List<DispatchLineView>? lines,  String? note,  String? number,  String? orderId,  String? orderNumber,  List<ReturnRef>? returns,  List<ReversalView>? reversals,  DateTime? reversibleUntil,  DispatchViewStatus? status,  String? transportReference,  DateTime? updatedAt,  String? updatedByMembershipId,  String? vehicleNumber,  int? version,  List<DispatchExpiryWarning>? warnings)  $default,) {final _that = this;
switch (_that) {
case _DispatchView():
return $default(_that.cancellation,_that.confirmedAt,_that.confirmedByMembershipId,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.dispatchDate,_that.driverName,_that.driverPhone,_that.godownId,_that.godownName,_that.history,_that.id,_that.lines,_that.note,_that.number,_that.orderId,_that.orderNumber,_that.returns,_that.reversals,_that.reversibleUntil,_that.status,_that.transportReference,_that.updatedAt,_that.updatedByMembershipId,_that.vehicleNumber,_that.version,_that.warnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DispatchCancellationView? cancellation,  DateTime? confirmedAt,  String? confirmedByMembershipId,  DateTime? createdAt,  String? createdByMembershipId,  DispatchCustomerRef? customer,  String? dispatchDate,  String? driverName,  String? driverPhone,  String? godownId,  String? godownName,  List<AuditSummary>? history,  String? id,  List<DispatchLineView>? lines,  String? note,  String? number,  String? orderId,  String? orderNumber,  List<ReturnRef>? returns,  List<ReversalView>? reversals,  DateTime? reversibleUntil,  DispatchViewStatus? status,  String? transportReference,  DateTime? updatedAt,  String? updatedByMembershipId,  String? vehicleNumber,  int? version,  List<DispatchExpiryWarning>? warnings)?  $default,) {final _that = this;
switch (_that) {
case _DispatchView() when $default != null:
return $default(_that.cancellation,_that.confirmedAt,_that.confirmedByMembershipId,_that.createdAt,_that.createdByMembershipId,_that.customer,_that.dispatchDate,_that.driverName,_that.driverPhone,_that.godownId,_that.godownName,_that.history,_that.id,_that.lines,_that.note,_that.number,_that.orderId,_that.orderNumber,_that.returns,_that.reversals,_that.reversibleUntil,_that.status,_that.transportReference,_that.updatedAt,_that.updatedByMembershipId,_that.vehicleNumber,_that.version,_that.warnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchView implements DispatchView {
  const _DispatchView({this.cancellation, this.confirmedAt, this.confirmedByMembershipId, this.createdAt, this.createdByMembershipId, this.customer, this.dispatchDate, this.driverName, this.driverPhone, this.godownId, this.godownName, final  List<AuditSummary>? history, this.id, final  List<DispatchLineView>? lines, this.note, this.number, this.orderId, this.orderNumber, final  List<ReturnRef>? returns, final  List<ReversalView>? reversals, this.reversibleUntil, this.status, this.transportReference, this.updatedAt, this.updatedByMembershipId, this.vehicleNumber, this.version, final  List<DispatchExpiryWarning>? warnings}): _history = history,_lines = lines,_returns = returns,_reversals = reversals,_warnings = warnings;
  factory _DispatchView.fromJson(Map<String, dynamic> json) => _$DispatchViewFromJson(json);

@override final  DispatchCancellationView? cancellation;
@override final  DateTime? confirmedAt;
@override final  String? confirmedByMembershipId;
@override final  DateTime? createdAt;
@override final  String? createdByMembershipId;
@override final  DispatchCustomerRef? customer;
/// the business date goods left; the confirmation date unless set (calendar date, yyyy-MM-dd)
@override final  String? dispatchDate;
@override final  String? driverName;
@override final  String? driverPhone;
@override final  String? godownId;
@override final  String? godownName;
/// who did what to the dispatch, oldest first
 final  List<AuditSummary>? _history;
/// who did what to the dispatch, oldest first
@override List<AuditSummary>? get history {
  final value = _history;
  if (value == null) return null;
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? id;
 final  List<DispatchLineView>? _lines;
@override List<DispatchLineView>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
/// assigned at confirmation
@override final  String? number;
@override final  String? orderId;
@override final  String? orderNumber;
 final  List<ReturnRef>? _returns;
@override List<ReturnRef>? get returns {
  final value = _returns;
  if (value == null) return null;
  if (_returns is EqualUnmodifiableListView) return _returns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<ReversalView>? _reversals;
@override List<ReversalView>? get reversals {
  final value = _reversals;
  if (value == null) return null;
  if (_reversals is EqualUnmodifiableListView) return _reversals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// when a confirmed dispatch stops being reversible; <code>null</code> without a window
@override final  DateTime? reversibleUntil;
@override final  DispatchViewStatus? status;
@override final  String? transportReference;
@override final  DateTime? updatedAt;
@override final  String? updatedByMembershipId;
@override final  String? vehicleNumber;
@override final  int? version;
/// batches that expired or expire soon: on a draft as of today, once confirmed as.
///                         of the dispatch date.
 final  List<DispatchExpiryWarning>? _warnings;
/// batches that expired or expire soon: on a draft as of today, once confirmed as.
///                         of the dispatch date.
@override List<DispatchExpiryWarning>? get warnings {
  final value = _warnings;
  if (value == null) return null;
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of DispatchView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchViewCopyWith<_DispatchView> get copyWith => __$DispatchViewCopyWithImpl<_DispatchView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchView&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.confirmedByMembershipId, confirmedByMembershipId) || other.confirmedByMembershipId == confirmedByMembershipId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.dispatchDate, dispatchDate) || other.dispatchDate == dispatchDate)&&(identical(other.driverName, driverName) || other.driverName == driverName)&&(identical(other.driverPhone, driverPhone) || other.driverPhone == driverPhone)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&const DeepCollectionEquality().equals(other._history, _history)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&const DeepCollectionEquality().equals(other._returns, _returns)&&const DeepCollectionEquality().equals(other._reversals, _reversals)&&(identical(other.reversibleUntil, reversibleUntil) || other.reversibleUntil == reversibleUntil)&&(identical(other.status, status) || other.status == status)&&(identical(other.transportReference, transportReference) || other.transportReference == transportReference)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedByMembershipId, updatedByMembershipId) || other.updatedByMembershipId == updatedByMembershipId)&&(identical(other.vehicleNumber, vehicleNumber) || other.vehicleNumber == vehicleNumber)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other._warnings, _warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,cancellation,confirmedAt,confirmedByMembershipId,createdAt,createdByMembershipId,customer,dispatchDate,driverName,driverPhone,godownId,godownName,const DeepCollectionEquality().hash(_history),id,const DeepCollectionEquality().hash(_lines),note,number,orderId,orderNumber,const DeepCollectionEquality().hash(_returns),const DeepCollectionEquality().hash(_reversals),reversibleUntil,status,transportReference,updatedAt,updatedByMembershipId,vehicleNumber,version,const DeepCollectionEquality().hash(_warnings)]);

@override
String toString() {
  return 'DispatchView(cancellation: $cancellation, confirmedAt: $confirmedAt, confirmedByMembershipId: $confirmedByMembershipId, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, customer: $customer, dispatchDate: $dispatchDate, driverName: $driverName, driverPhone: $driverPhone, godownId: $godownId, godownName: $godownName, history: $history, id: $id, lines: $lines, note: $note, number: $number, orderId: $orderId, orderNumber: $orderNumber, returns: $returns, reversals: $reversals, reversibleUntil: $reversibleUntil, status: $status, transportReference: $transportReference, updatedAt: $updatedAt, updatedByMembershipId: $updatedByMembershipId, vehicleNumber: $vehicleNumber, version: $version, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class _$DispatchViewCopyWith<$Res> implements $DispatchViewCopyWith<$Res> {
  factory _$DispatchViewCopyWith(_DispatchView value, $Res Function(_DispatchView) _then) = __$DispatchViewCopyWithImpl;
@override @useResult
$Res call({
 DispatchCancellationView? cancellation, DateTime? confirmedAt, String? confirmedByMembershipId, DateTime? createdAt, String? createdByMembershipId, DispatchCustomerRef? customer, String? dispatchDate, String? driverName, String? driverPhone, String? godownId, String? godownName, List<AuditSummary>? history, String? id, List<DispatchLineView>? lines, String? note, String? number, String? orderId, String? orderNumber, List<ReturnRef>? returns, List<ReversalView>? reversals, DateTime? reversibleUntil, DispatchViewStatus? status, String? transportReference, DateTime? updatedAt, String? updatedByMembershipId, String? vehicleNumber, int? version, List<DispatchExpiryWarning>? warnings
});


@override $DispatchCancellationViewCopyWith<$Res>? get cancellation;@override $DispatchCustomerRefCopyWith<$Res>? get customer;

}
/// @nodoc
class __$DispatchViewCopyWithImpl<$Res>
    implements _$DispatchViewCopyWith<$Res> {
  __$DispatchViewCopyWithImpl(this._self, this._then);

  final _DispatchView _self;
  final $Res Function(_DispatchView) _then;

/// Create a copy of DispatchView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cancellation = freezed,Object? confirmedAt = freezed,Object? confirmedByMembershipId = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? customer = freezed,Object? dispatchDate = freezed,Object? driverName = freezed,Object? driverPhone = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? history = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? number = freezed,Object? orderId = freezed,Object? orderNumber = freezed,Object? returns = freezed,Object? reversals = freezed,Object? reversibleUntil = freezed,Object? status = freezed,Object? transportReference = freezed,Object? updatedAt = freezed,Object? updatedByMembershipId = freezed,Object? vehicleNumber = freezed,Object? version = freezed,Object? warnings = freezed,}) {
  return _then(_DispatchView(
cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as DispatchCancellationView?,confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,confirmedByMembershipId: freezed == confirmedByMembershipId ? _self.confirmedByMembershipId : confirmedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as DispatchCustomerRef?,dispatchDate: freezed == dispatchDate ? _self.dispatchDate : dispatchDate // ignore: cast_nullable_to_non_nullable
as String?,driverName: freezed == driverName ? _self.driverName : driverName // ignore: cast_nullable_to_non_nullable
as String?,driverPhone: freezed == driverPhone ? _self.driverPhone : driverPhone // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,history: freezed == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<AuditSummary>?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<DispatchLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,orderNumber: freezed == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String?,returns: freezed == returns ? _self._returns : returns // ignore: cast_nullable_to_non_nullable
as List<ReturnRef>?,reversals: freezed == reversals ? _self._reversals : reversals // ignore: cast_nullable_to_non_nullable
as List<ReversalView>?,reversibleUntil: freezed == reversibleUntil ? _self.reversibleUntil : reversibleUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DispatchViewStatus?,transportReference: freezed == transportReference ? _self.transportReference : transportReference // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedByMembershipId: freezed == updatedByMembershipId ? _self.updatedByMembershipId : updatedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,vehicleNumber: freezed == vehicleNumber ? _self.vehicleNumber : vehicleNumber // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,warnings: freezed == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<DispatchExpiryWarning>?,
  ));
}

/// Create a copy of DispatchView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DispatchCancellationViewCopyWith<$Res>? get cancellation {
    if (_self.cancellation == null) {
    return null;
  }

  return $DispatchCancellationViewCopyWith<$Res>(_self.cancellation!, (value) {
    return _then(_self.copyWith(cancellation: value));
  });
}/// Create a copy of DispatchView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DispatchCustomerRefCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $DispatchCustomerRefCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
