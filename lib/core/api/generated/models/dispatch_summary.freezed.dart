// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchSummary {

 DateTime? get confirmedAt; DateTime? get createdAt; DispatchCustomerRef? get customer; String? get dispatchDate; String? get godownId; String? get godownName; String? get id; int? get lineCount; String? get number; String? get orderId; String? get orderNumber; DispatchSummaryStatus? get status; int? get version;
/// Create a copy of DispatchSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchSummaryCopyWith<DispatchSummary> get copyWith => _$DispatchSummaryCopyWithImpl<DispatchSummary>(this as DispatchSummary, _$identity);

  /// Serializes this DispatchSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchSummary&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.dispatchDate, dispatchDate) || other.dispatchDate == dispatchDate)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.id, id) || other.id == id)&&(identical(other.lineCount, lineCount) || other.lineCount == lineCount)&&(identical(other.number, number) || other.number == number)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,confirmedAt,createdAt,customer,dispatchDate,godownId,godownName,id,lineCount,number,orderId,orderNumber,status,version);

@override
String toString() {
  return 'DispatchSummary(confirmedAt: $confirmedAt, createdAt: $createdAt, customer: $customer, dispatchDate: $dispatchDate, godownId: $godownId, godownName: $godownName, id: $id, lineCount: $lineCount, number: $number, orderId: $orderId, orderNumber: $orderNumber, status: $status, version: $version)';
}


}

/// @nodoc
abstract mixin class $DispatchSummaryCopyWith<$Res>  {
  factory $DispatchSummaryCopyWith(DispatchSummary value, $Res Function(DispatchSummary) _then) = _$DispatchSummaryCopyWithImpl;
@useResult
$Res call({
 DateTime? confirmedAt, DateTime? createdAt, DispatchCustomerRef? customer, String? dispatchDate, String? godownId, String? godownName, String? id, int? lineCount, String? number, String? orderId, String? orderNumber, DispatchSummaryStatus? status, int? version
});


$DispatchCustomerRefCopyWith<$Res>? get customer;

}
/// @nodoc
class _$DispatchSummaryCopyWithImpl<$Res>
    implements $DispatchSummaryCopyWith<$Res> {
  _$DispatchSummaryCopyWithImpl(this._self, this._then);

  final DispatchSummary _self;
  final $Res Function(DispatchSummary) _then;

/// Create a copy of DispatchSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? confirmedAt = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? dispatchDate = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? id = freezed,Object? lineCount = freezed,Object? number = freezed,Object? orderId = freezed,Object? orderNumber = freezed,Object? status = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as DispatchCustomerRef?,dispatchDate: freezed == dispatchDate ? _self.dispatchDate : dispatchDate // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lineCount: freezed == lineCount ? _self.lineCount : lineCount // ignore: cast_nullable_to_non_nullable
as int?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,orderNumber: freezed == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DispatchSummaryStatus?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of DispatchSummary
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


/// Adds pattern-matching-related methods to [DispatchSummary].
extension DispatchSummaryPatterns on DispatchSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchSummary value)  $default,){
final _that = this;
switch (_that) {
case _DispatchSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchSummary value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? confirmedAt,  DateTime? createdAt,  DispatchCustomerRef? customer,  String? dispatchDate,  String? godownId,  String? godownName,  String? id,  int? lineCount,  String? number,  String? orderId,  String? orderNumber,  DispatchSummaryStatus? status,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchSummary() when $default != null:
return $default(_that.confirmedAt,_that.createdAt,_that.customer,_that.dispatchDate,_that.godownId,_that.godownName,_that.id,_that.lineCount,_that.number,_that.orderId,_that.orderNumber,_that.status,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? confirmedAt,  DateTime? createdAt,  DispatchCustomerRef? customer,  String? dispatchDate,  String? godownId,  String? godownName,  String? id,  int? lineCount,  String? number,  String? orderId,  String? orderNumber,  DispatchSummaryStatus? status,  int? version)  $default,) {final _that = this;
switch (_that) {
case _DispatchSummary():
return $default(_that.confirmedAt,_that.createdAt,_that.customer,_that.dispatchDate,_that.godownId,_that.godownName,_that.id,_that.lineCount,_that.number,_that.orderId,_that.orderNumber,_that.status,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? confirmedAt,  DateTime? createdAt,  DispatchCustomerRef? customer,  String? dispatchDate,  String? godownId,  String? godownName,  String? id,  int? lineCount,  String? number,  String? orderId,  String? orderNumber,  DispatchSummaryStatus? status,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _DispatchSummary() when $default != null:
return $default(_that.confirmedAt,_that.createdAt,_that.customer,_that.dispatchDate,_that.godownId,_that.godownName,_that.id,_that.lineCount,_that.number,_that.orderId,_that.orderNumber,_that.status,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchSummary implements DispatchSummary {
  const _DispatchSummary({this.confirmedAt, this.createdAt, this.customer, this.dispatchDate, this.godownId, this.godownName, this.id, this.lineCount, this.number, this.orderId, this.orderNumber, this.status, this.version});
  factory _DispatchSummary.fromJson(Map<String, dynamic> json) => _$DispatchSummaryFromJson(json);

@override final  DateTime? confirmedAt;
@override final  DateTime? createdAt;
@override final  DispatchCustomerRef? customer;
@override final  String? dispatchDate;
@override final  String? godownId;
@override final  String? godownName;
@override final  String? id;
@override final  int? lineCount;
@override final  String? number;
@override final  String? orderId;
@override final  String? orderNumber;
@override final  DispatchSummaryStatus? status;
@override final  int? version;

/// Create a copy of DispatchSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchSummaryCopyWith<_DispatchSummary> get copyWith => __$DispatchSummaryCopyWithImpl<_DispatchSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchSummary&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.dispatchDate, dispatchDate) || other.dispatchDate == dispatchDate)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.id, id) || other.id == id)&&(identical(other.lineCount, lineCount) || other.lineCount == lineCount)&&(identical(other.number, number) || other.number == number)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,confirmedAt,createdAt,customer,dispatchDate,godownId,godownName,id,lineCount,number,orderId,orderNumber,status,version);

@override
String toString() {
  return 'DispatchSummary(confirmedAt: $confirmedAt, createdAt: $createdAt, customer: $customer, dispatchDate: $dispatchDate, godownId: $godownId, godownName: $godownName, id: $id, lineCount: $lineCount, number: $number, orderId: $orderId, orderNumber: $orderNumber, status: $status, version: $version)';
}


}

/// @nodoc
abstract mixin class _$DispatchSummaryCopyWith<$Res> implements $DispatchSummaryCopyWith<$Res> {
  factory _$DispatchSummaryCopyWith(_DispatchSummary value, $Res Function(_DispatchSummary) _then) = __$DispatchSummaryCopyWithImpl;
@override @useResult
$Res call({
 DateTime? confirmedAt, DateTime? createdAt, DispatchCustomerRef? customer, String? dispatchDate, String? godownId, String? godownName, String? id, int? lineCount, String? number, String? orderId, String? orderNumber, DispatchSummaryStatus? status, int? version
});


@override $DispatchCustomerRefCopyWith<$Res>? get customer;

}
/// @nodoc
class __$DispatchSummaryCopyWithImpl<$Res>
    implements _$DispatchSummaryCopyWith<$Res> {
  __$DispatchSummaryCopyWithImpl(this._self, this._then);

  final _DispatchSummary _self;
  final $Res Function(_DispatchSummary) _then;

/// Create a copy of DispatchSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? confirmedAt = freezed,Object? createdAt = freezed,Object? customer = freezed,Object? dispatchDate = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? id = freezed,Object? lineCount = freezed,Object? number = freezed,Object? orderId = freezed,Object? orderNumber = freezed,Object? status = freezed,Object? version = freezed,}) {
  return _then(_DispatchSummary(
confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as DispatchCustomerRef?,dispatchDate: freezed == dispatchDate ? _self.dispatchDate : dispatchDate // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lineCount: freezed == lineCount ? _self.lineCount : lineCount // ignore: cast_nullable_to_non_nullable
as int?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,orderNumber: freezed == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DispatchSummaryStatus?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of DispatchSummary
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
