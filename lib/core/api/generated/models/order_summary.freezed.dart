// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderSummary {

 DateTime? get createdAt; OrderCustomerRef? get customer; String? get godownId; String? get godownName; String? get id; int? get lineCount; String? get number; String? get promisedDate; String? get requestedDate; OrderSummaryStatus? get status;/// paise; <code>null</code> while a draft line has no price
 int? get total; DateTime? get updatedAt; int? get version;
/// Create a copy of OrderSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderSummaryCopyWith<OrderSummary> get copyWith => _$OrderSummaryCopyWithImpl<OrderSummary>(this as OrderSummary, _$identity);

  /// Serializes this OrderSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderSummary&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.id, id) || other.id == id)&&(identical(other.lineCount, lineCount) || other.lineCount == lineCount)&&(identical(other.number, number) || other.number == number)&&(identical(other.promisedDate, promisedDate) || other.promisedDate == promisedDate)&&(identical(other.requestedDate, requestedDate) || other.requestedDate == requestedDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.total, total) || other.total == total)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,customer,godownId,godownName,id,lineCount,number,promisedDate,requestedDate,status,total,updatedAt,version);

@override
String toString() {
  return 'OrderSummary(createdAt: $createdAt, customer: $customer, godownId: $godownId, godownName: $godownName, id: $id, lineCount: $lineCount, number: $number, promisedDate: $promisedDate, requestedDate: $requestedDate, status: $status, total: $total, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class $OrderSummaryCopyWith<$Res>  {
  factory $OrderSummaryCopyWith(OrderSummary value, $Res Function(OrderSummary) _then) = _$OrderSummaryCopyWithImpl;
@useResult
$Res call({
 DateTime? createdAt, OrderCustomerRef? customer, String? godownId, String? godownName, String? id, int? lineCount, String? number, String? promisedDate, String? requestedDate, OrderSummaryStatus? status, int? total, DateTime? updatedAt, int? version
});


$OrderCustomerRefCopyWith<$Res>? get customer;

}
/// @nodoc
class _$OrderSummaryCopyWithImpl<$Res>
    implements $OrderSummaryCopyWith<$Res> {
  _$OrderSummaryCopyWithImpl(this._self, this._then);

  final OrderSummary _self;
  final $Res Function(OrderSummary) _then;

/// Create a copy of OrderSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createdAt = freezed,Object? customer = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? id = freezed,Object? lineCount = freezed,Object? number = freezed,Object? promisedDate = freezed,Object? requestedDate = freezed,Object? status = freezed,Object? total = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as OrderCustomerRef?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lineCount: freezed == lineCount ? _self.lineCount : lineCount // ignore: cast_nullable_to_non_nullable
as int?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,promisedDate: freezed == promisedDate ? _self.promisedDate : promisedDate // ignore: cast_nullable_to_non_nullable
as String?,requestedDate: freezed == requestedDate ? _self.requestedDate : requestedDate // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderSummaryStatus?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of OrderSummary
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
}
}


/// Adds pattern-matching-related methods to [OrderSummary].
extension OrderSummaryPatterns on OrderSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderSummary value)  $default,){
final _that = this;
switch (_that) {
case _OrderSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderSummary value)?  $default,){
final _that = this;
switch (_that) {
case _OrderSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? createdAt,  OrderCustomerRef? customer,  String? godownId,  String? godownName,  String? id,  int? lineCount,  String? number,  String? promisedDate,  String? requestedDate,  OrderSummaryStatus? status,  int? total,  DateTime? updatedAt,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderSummary() when $default != null:
return $default(_that.createdAt,_that.customer,_that.godownId,_that.godownName,_that.id,_that.lineCount,_that.number,_that.promisedDate,_that.requestedDate,_that.status,_that.total,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? createdAt,  OrderCustomerRef? customer,  String? godownId,  String? godownName,  String? id,  int? lineCount,  String? number,  String? promisedDate,  String? requestedDate,  OrderSummaryStatus? status,  int? total,  DateTime? updatedAt,  int? version)  $default,) {final _that = this;
switch (_that) {
case _OrderSummary():
return $default(_that.createdAt,_that.customer,_that.godownId,_that.godownName,_that.id,_that.lineCount,_that.number,_that.promisedDate,_that.requestedDate,_that.status,_that.total,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? createdAt,  OrderCustomerRef? customer,  String? godownId,  String? godownName,  String? id,  int? lineCount,  String? number,  String? promisedDate,  String? requestedDate,  OrderSummaryStatus? status,  int? total,  DateTime? updatedAt,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _OrderSummary() when $default != null:
return $default(_that.createdAt,_that.customer,_that.godownId,_that.godownName,_that.id,_that.lineCount,_that.number,_that.promisedDate,_that.requestedDate,_that.status,_that.total,_that.updatedAt,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderSummary implements OrderSummary {
  const _OrderSummary({this.createdAt, this.customer, this.godownId, this.godownName, this.id, this.lineCount, this.number, this.promisedDate, this.requestedDate, this.status, this.total, this.updatedAt, this.version});
  factory _OrderSummary.fromJson(Map<String, dynamic> json) => _$OrderSummaryFromJson(json);

@override final  DateTime? createdAt;
@override final  OrderCustomerRef? customer;
@override final  String? godownId;
@override final  String? godownName;
@override final  String? id;
@override final  int? lineCount;
@override final  String? number;
@override final  String? promisedDate;
@override final  String? requestedDate;
@override final  OrderSummaryStatus? status;
/// paise; <code>null</code> while a draft line has no price
@override final  int? total;
@override final  DateTime? updatedAt;
@override final  int? version;

/// Create a copy of OrderSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderSummaryCopyWith<_OrderSummary> get copyWith => __$OrderSummaryCopyWithImpl<_OrderSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderSummary&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.id, id) || other.id == id)&&(identical(other.lineCount, lineCount) || other.lineCount == lineCount)&&(identical(other.number, number) || other.number == number)&&(identical(other.promisedDate, promisedDate) || other.promisedDate == promisedDate)&&(identical(other.requestedDate, requestedDate) || other.requestedDate == requestedDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.total, total) || other.total == total)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,customer,godownId,godownName,id,lineCount,number,promisedDate,requestedDate,status,total,updatedAt,version);

@override
String toString() {
  return 'OrderSummary(createdAt: $createdAt, customer: $customer, godownId: $godownId, godownName: $godownName, id: $id, lineCount: $lineCount, number: $number, promisedDate: $promisedDate, requestedDate: $requestedDate, status: $status, total: $total, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class _$OrderSummaryCopyWith<$Res> implements $OrderSummaryCopyWith<$Res> {
  factory _$OrderSummaryCopyWith(_OrderSummary value, $Res Function(_OrderSummary) _then) = __$OrderSummaryCopyWithImpl;
@override @useResult
$Res call({
 DateTime? createdAt, OrderCustomerRef? customer, String? godownId, String? godownName, String? id, int? lineCount, String? number, String? promisedDate, String? requestedDate, OrderSummaryStatus? status, int? total, DateTime? updatedAt, int? version
});


@override $OrderCustomerRefCopyWith<$Res>? get customer;

}
/// @nodoc
class __$OrderSummaryCopyWithImpl<$Res>
    implements _$OrderSummaryCopyWith<$Res> {
  __$OrderSummaryCopyWithImpl(this._self, this._then);

  final _OrderSummary _self;
  final $Res Function(_OrderSummary) _then;

/// Create a copy of OrderSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createdAt = freezed,Object? customer = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? id = freezed,Object? lineCount = freezed,Object? number = freezed,Object? promisedDate = freezed,Object? requestedDate = freezed,Object? status = freezed,Object? total = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_OrderSummary(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as OrderCustomerRef?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lineCount: freezed == lineCount ? _self.lineCount : lineCount // ignore: cast_nullable_to_non_nullable
as int?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,promisedDate: freezed == promisedDate ? _self.promisedDate : promisedDate // ignore: cast_nullable_to_non_nullable
as String?,requestedDate: freezed == requestedDate ? _self.requestedDate : requestedDate // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderSummaryStatus?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of OrderSummary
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
}
}

// dart format on
