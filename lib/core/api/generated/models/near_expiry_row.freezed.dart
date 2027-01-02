// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'near_expiry_row.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NearExpiryRow {

 String? get baseUnit; String? get batchId; String? get batchNumber;/// from the as-of date; negative once expired
 int? get daysToExpiry; String? get expiryDate; String? get godownId; String? get godownName; String? get manufactureDate; String? get productId; String? get productName;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity; String? get sku; NearExpiryRowStatus? get status;/// quantity at the batch's buying price, in paise; <code>null</code> without a buying price or.
///                      without {@link Permission#PRODUCT_COST_READ Permission#PRODUCT_COST_READ}.
 int? get value;
/// Create a copy of NearExpiryRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NearExpiryRowCopyWith<NearExpiryRow> get copyWith => _$NearExpiryRowCopyWithImpl<NearExpiryRow>(this as NearExpiryRow, _$identity);

  /// Serializes this NearExpiryRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NearExpiryRow&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.daysToExpiry, daysToExpiry) || other.daysToExpiry == daysToExpiry)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.manufactureDate, manufactureDate) || other.manufactureDate == manufactureDate)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.status, status) || other.status == status)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseUnit,batchId,batchNumber,daysToExpiry,expiryDate,godownId,godownName,manufactureDate,productId,productName,quantity,sku,status,value);

@override
String toString() {
  return 'NearExpiryRow(baseUnit: $baseUnit, batchId: $batchId, batchNumber: $batchNumber, daysToExpiry: $daysToExpiry, expiryDate: $expiryDate, godownId: $godownId, godownName: $godownName, manufactureDate: $manufactureDate, productId: $productId, productName: $productName, quantity: $quantity, sku: $sku, status: $status, value: $value)';
}


}

/// @nodoc
abstract mixin class $NearExpiryRowCopyWith<$Res>  {
  factory $NearExpiryRowCopyWith(NearExpiryRow value, $Res Function(NearExpiryRow) _then) = _$NearExpiryRowCopyWithImpl;
@useResult
$Res call({
 String? baseUnit, String? batchId, String? batchNumber, int? daysToExpiry, String? expiryDate, String? godownId, String? godownName, String? manufactureDate, String? productId, String? productName, String? quantity, String? sku, NearExpiryRowStatus? status, int? value
});




}
/// @nodoc
class _$NearExpiryRowCopyWithImpl<$Res>
    implements $NearExpiryRowCopyWith<$Res> {
  _$NearExpiryRowCopyWithImpl(this._self, this._then);

  final NearExpiryRow _self;
  final $Res Function(NearExpiryRow) _then;

/// Create a copy of NearExpiryRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseUnit = freezed,Object? batchId = freezed,Object? batchNumber = freezed,Object? daysToExpiry = freezed,Object? expiryDate = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? manufactureDate = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? sku = freezed,Object? status = freezed,Object? value = freezed,}) {
  return _then(_self.copyWith(
baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,daysToExpiry: freezed == daysToExpiry ? _self.daysToExpiry : daysToExpiry // ignore: cast_nullable_to_non_nullable
as int?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,manufactureDate: freezed == manufactureDate ? _self.manufactureDate : manufactureDate // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NearExpiryRowStatus?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [NearExpiryRow].
extension NearExpiryRowPatterns on NearExpiryRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NearExpiryRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NearExpiryRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NearExpiryRow value)  $default,){
final _that = this;
switch (_that) {
case _NearExpiryRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NearExpiryRow value)?  $default,){
final _that = this;
switch (_that) {
case _NearExpiryRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? baseUnit,  String? batchId,  String? batchNumber,  int? daysToExpiry,  String? expiryDate,  String? godownId,  String? godownName,  String? manufactureDate,  String? productId,  String? productName,  String? quantity,  String? sku,  NearExpiryRowStatus? status,  int? value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NearExpiryRow() when $default != null:
return $default(_that.baseUnit,_that.batchId,_that.batchNumber,_that.daysToExpiry,_that.expiryDate,_that.godownId,_that.godownName,_that.manufactureDate,_that.productId,_that.productName,_that.quantity,_that.sku,_that.status,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? baseUnit,  String? batchId,  String? batchNumber,  int? daysToExpiry,  String? expiryDate,  String? godownId,  String? godownName,  String? manufactureDate,  String? productId,  String? productName,  String? quantity,  String? sku,  NearExpiryRowStatus? status,  int? value)  $default,) {final _that = this;
switch (_that) {
case _NearExpiryRow():
return $default(_that.baseUnit,_that.batchId,_that.batchNumber,_that.daysToExpiry,_that.expiryDate,_that.godownId,_that.godownName,_that.manufactureDate,_that.productId,_that.productName,_that.quantity,_that.sku,_that.status,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? baseUnit,  String? batchId,  String? batchNumber,  int? daysToExpiry,  String? expiryDate,  String? godownId,  String? godownName,  String? manufactureDate,  String? productId,  String? productName,  String? quantity,  String? sku,  NearExpiryRowStatus? status,  int? value)?  $default,) {final _that = this;
switch (_that) {
case _NearExpiryRow() when $default != null:
return $default(_that.baseUnit,_that.batchId,_that.batchNumber,_that.daysToExpiry,_that.expiryDate,_that.godownId,_that.godownName,_that.manufactureDate,_that.productId,_that.productName,_that.quantity,_that.sku,_that.status,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NearExpiryRow implements NearExpiryRow {
  const _NearExpiryRow({this.baseUnit, this.batchId, this.batchNumber, this.daysToExpiry, this.expiryDate, this.godownId, this.godownName, this.manufactureDate, this.productId, this.productName, this.quantity, this.sku, this.status, this.value});
  factory _NearExpiryRow.fromJson(Map<String, dynamic> json) => _$NearExpiryRowFromJson(json);

@override final  String? baseUnit;
@override final  String? batchId;
@override final  String? batchNumber;
/// from the as-of date; negative once expired
@override final  int? daysToExpiry;
@override final  String? expiryDate;
@override final  String? godownId;
@override final  String? godownName;
@override final  String? manufactureDate;
@override final  String? productId;
@override final  String? productName;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
@override final  String? sku;
@override final  NearExpiryRowStatus? status;
/// quantity at the batch's buying price, in paise; <code>null</code> without a buying price or.
///                      without {@link Permission#PRODUCT_COST_READ Permission#PRODUCT_COST_READ}.
@override final  int? value;

/// Create a copy of NearExpiryRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NearExpiryRowCopyWith<_NearExpiryRow> get copyWith => __$NearExpiryRowCopyWithImpl<_NearExpiryRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NearExpiryRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NearExpiryRow&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.daysToExpiry, daysToExpiry) || other.daysToExpiry == daysToExpiry)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.manufactureDate, manufactureDate) || other.manufactureDate == manufactureDate)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.status, status) || other.status == status)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseUnit,batchId,batchNumber,daysToExpiry,expiryDate,godownId,godownName,manufactureDate,productId,productName,quantity,sku,status,value);

@override
String toString() {
  return 'NearExpiryRow(baseUnit: $baseUnit, batchId: $batchId, batchNumber: $batchNumber, daysToExpiry: $daysToExpiry, expiryDate: $expiryDate, godownId: $godownId, godownName: $godownName, manufactureDate: $manufactureDate, productId: $productId, productName: $productName, quantity: $quantity, sku: $sku, status: $status, value: $value)';
}


}

/// @nodoc
abstract mixin class _$NearExpiryRowCopyWith<$Res> implements $NearExpiryRowCopyWith<$Res> {
  factory _$NearExpiryRowCopyWith(_NearExpiryRow value, $Res Function(_NearExpiryRow) _then) = __$NearExpiryRowCopyWithImpl;
@override @useResult
$Res call({
 String? baseUnit, String? batchId, String? batchNumber, int? daysToExpiry, String? expiryDate, String? godownId, String? godownName, String? manufactureDate, String? productId, String? productName, String? quantity, String? sku, NearExpiryRowStatus? status, int? value
});




}
/// @nodoc
class __$NearExpiryRowCopyWithImpl<$Res>
    implements _$NearExpiryRowCopyWith<$Res> {
  __$NearExpiryRowCopyWithImpl(this._self, this._then);

  final _NearExpiryRow _self;
  final $Res Function(_NearExpiryRow) _then;

/// Create a copy of NearExpiryRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseUnit = freezed,Object? batchId = freezed,Object? batchNumber = freezed,Object? daysToExpiry = freezed,Object? expiryDate = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? manufactureDate = freezed,Object? productId = freezed,Object? productName = freezed,Object? quantity = freezed,Object? sku = freezed,Object? status = freezed,Object? value = freezed,}) {
  return _then(_NearExpiryRow(
baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,daysToExpiry: freezed == daysToExpiry ? _self.daysToExpiry : daysToExpiry // ignore: cast_nullable_to_non_nullable
as int?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,manufactureDate: freezed == manufactureDate ? _self.manufactureDate : manufactureDate // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NearExpiryRowStatus?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
