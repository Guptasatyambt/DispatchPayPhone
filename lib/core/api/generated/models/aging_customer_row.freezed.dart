// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aging_customer_row.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgingCustomerRow {

 AgingAmounts? get amounts; String? get customerId; String? get customerName; int? get openInvoices;
/// Create a copy of AgingCustomerRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgingCustomerRowCopyWith<AgingCustomerRow> get copyWith => _$AgingCustomerRowCopyWithImpl<AgingCustomerRow>(this as AgingCustomerRow, _$identity);

  /// Serializes this AgingCustomerRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgingCustomerRow&&(identical(other.amounts, amounts) || other.amounts == amounts)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.openInvoices, openInvoices) || other.openInvoices == openInvoices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amounts,customerId,customerName,openInvoices);

@override
String toString() {
  return 'AgingCustomerRow(amounts: $amounts, customerId: $customerId, customerName: $customerName, openInvoices: $openInvoices)';
}


}

/// @nodoc
abstract mixin class $AgingCustomerRowCopyWith<$Res>  {
  factory $AgingCustomerRowCopyWith(AgingCustomerRow value, $Res Function(AgingCustomerRow) _then) = _$AgingCustomerRowCopyWithImpl;
@useResult
$Res call({
 AgingAmounts? amounts, String? customerId, String? customerName, int? openInvoices
});


$AgingAmountsCopyWith<$Res>? get amounts;

}
/// @nodoc
class _$AgingCustomerRowCopyWithImpl<$Res>
    implements $AgingCustomerRowCopyWith<$Res> {
  _$AgingCustomerRowCopyWithImpl(this._self, this._then);

  final AgingCustomerRow _self;
  final $Res Function(AgingCustomerRow) _then;

/// Create a copy of AgingCustomerRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amounts = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? openInvoices = freezed,}) {
  return _then(_self.copyWith(
amounts: freezed == amounts ? _self.amounts : amounts // ignore: cast_nullable_to_non_nullable
as AgingAmounts?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,openInvoices: freezed == openInvoices ? _self.openInvoices : openInvoices // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of AgingCustomerRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgingAmountsCopyWith<$Res>? get amounts {
    if (_self.amounts == null) {
    return null;
  }

  return $AgingAmountsCopyWith<$Res>(_self.amounts!, (value) {
    return _then(_self.copyWith(amounts: value));
  });
}
}


/// Adds pattern-matching-related methods to [AgingCustomerRow].
extension AgingCustomerRowPatterns on AgingCustomerRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgingCustomerRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgingCustomerRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgingCustomerRow value)  $default,){
final _that = this;
switch (_that) {
case _AgingCustomerRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgingCustomerRow value)?  $default,){
final _that = this;
switch (_that) {
case _AgingCustomerRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AgingAmounts? amounts,  String? customerId,  String? customerName,  int? openInvoices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgingCustomerRow() when $default != null:
return $default(_that.amounts,_that.customerId,_that.customerName,_that.openInvoices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AgingAmounts? amounts,  String? customerId,  String? customerName,  int? openInvoices)  $default,) {final _that = this;
switch (_that) {
case _AgingCustomerRow():
return $default(_that.amounts,_that.customerId,_that.customerName,_that.openInvoices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AgingAmounts? amounts,  String? customerId,  String? customerName,  int? openInvoices)?  $default,) {final _that = this;
switch (_that) {
case _AgingCustomerRow() when $default != null:
return $default(_that.amounts,_that.customerId,_that.customerName,_that.openInvoices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AgingCustomerRow implements AgingCustomerRow {
  const _AgingCustomerRow({this.amounts, this.customerId, this.customerName, this.openInvoices});
  factory _AgingCustomerRow.fromJson(Map<String, dynamic> json) => _$AgingCustomerRowFromJson(json);

@override final  AgingAmounts? amounts;
@override final  String? customerId;
@override final  String? customerName;
@override final  int? openInvoices;

/// Create a copy of AgingCustomerRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgingCustomerRowCopyWith<_AgingCustomerRow> get copyWith => __$AgingCustomerRowCopyWithImpl<_AgingCustomerRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AgingCustomerRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgingCustomerRow&&(identical(other.amounts, amounts) || other.amounts == amounts)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.openInvoices, openInvoices) || other.openInvoices == openInvoices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amounts,customerId,customerName,openInvoices);

@override
String toString() {
  return 'AgingCustomerRow(amounts: $amounts, customerId: $customerId, customerName: $customerName, openInvoices: $openInvoices)';
}


}

/// @nodoc
abstract mixin class _$AgingCustomerRowCopyWith<$Res> implements $AgingCustomerRowCopyWith<$Res> {
  factory _$AgingCustomerRowCopyWith(_AgingCustomerRow value, $Res Function(_AgingCustomerRow) _then) = __$AgingCustomerRowCopyWithImpl;
@override @useResult
$Res call({
 AgingAmounts? amounts, String? customerId, String? customerName, int? openInvoices
});


@override $AgingAmountsCopyWith<$Res>? get amounts;

}
/// @nodoc
class __$AgingCustomerRowCopyWithImpl<$Res>
    implements _$AgingCustomerRowCopyWith<$Res> {
  __$AgingCustomerRowCopyWithImpl(this._self, this._then);

  final _AgingCustomerRow _self;
  final $Res Function(_AgingCustomerRow) _then;

/// Create a copy of AgingCustomerRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amounts = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? openInvoices = freezed,}) {
  return _then(_AgingCustomerRow(
amounts: freezed == amounts ? _self.amounts : amounts // ignore: cast_nullable_to_non_nullable
as AgingAmounts?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,openInvoices: freezed == openInvoices ? _self.openInvoices : openInvoices // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of AgingCustomerRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgingAmountsCopyWith<$Res>? get amounts {
    if (_self.amounts == null) {
    return null;
  }

  return $AgingAmountsCopyWith<$Res>(_self.amounts!, (value) {
    return _then(_self.copyWith(amounts: value));
  });
}
}

// dart format on
