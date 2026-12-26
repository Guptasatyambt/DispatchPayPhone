// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_sales.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardSales {

 String? get asOf; int? get days; DashboardCount? get dispatched; String? get from; DashboardOrders? get orders; DashboardCount? get returns;
/// Create a copy of DashboardSales
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardSalesCopyWith<DashboardSales> get copyWith => _$DashboardSalesCopyWithImpl<DashboardSales>(this as DashboardSales, _$identity);

  /// Serializes this DashboardSales to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardSales&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.days, days) || other.days == days)&&(identical(other.dispatched, dispatched) || other.dispatched == dispatched)&&(identical(other.from, from) || other.from == from)&&(identical(other.orders, orders) || other.orders == orders)&&(identical(other.returns, returns) || other.returns == returns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,days,dispatched,from,orders,returns);

@override
String toString() {
  return 'DashboardSales(asOf: $asOf, days: $days, dispatched: $dispatched, from: $from, orders: $orders, returns: $returns)';
}


}

/// @nodoc
abstract mixin class $DashboardSalesCopyWith<$Res>  {
  factory $DashboardSalesCopyWith(DashboardSales value, $Res Function(DashboardSales) _then) = _$DashboardSalesCopyWithImpl;
@useResult
$Res call({
 String? asOf, int? days, DashboardCount? dispatched, String? from, DashboardOrders? orders, DashboardCount? returns
});


$DashboardCountCopyWith<$Res>? get dispatched;$DashboardOrdersCopyWith<$Res>? get orders;$DashboardCountCopyWith<$Res>? get returns;

}
/// @nodoc
class _$DashboardSalesCopyWithImpl<$Res>
    implements $DashboardSalesCopyWith<$Res> {
  _$DashboardSalesCopyWithImpl(this._self, this._then);

  final DashboardSales _self;
  final $Res Function(DashboardSales) _then;

/// Create a copy of DashboardSales
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asOf = freezed,Object? days = freezed,Object? dispatched = freezed,Object? from = freezed,Object? orders = freezed,Object? returns = freezed,}) {
  return _then(_self.copyWith(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,dispatched: freezed == dispatched ? _self.dispatched : dispatched // ignore: cast_nullable_to_non_nullable
as DashboardCount?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,orders: freezed == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as DashboardOrders?,returns: freezed == returns ? _self.returns : returns // ignore: cast_nullable_to_non_nullable
as DashboardCount?,
  ));
}
/// Create a copy of DashboardSales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardCountCopyWith<$Res>? get dispatched {
    if (_self.dispatched == null) {
    return null;
  }

  return $DashboardCountCopyWith<$Res>(_self.dispatched!, (value) {
    return _then(_self.copyWith(dispatched: value));
  });
}/// Create a copy of DashboardSales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardOrdersCopyWith<$Res>? get orders {
    if (_self.orders == null) {
    return null;
  }

  return $DashboardOrdersCopyWith<$Res>(_self.orders!, (value) {
    return _then(_self.copyWith(orders: value));
  });
}/// Create a copy of DashboardSales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardCountCopyWith<$Res>? get returns {
    if (_self.returns == null) {
    return null;
  }

  return $DashboardCountCopyWith<$Res>(_self.returns!, (value) {
    return _then(_self.copyWith(returns: value));
  });
}
}


/// Adds pattern-matching-related methods to [DashboardSales].
extension DashboardSalesPatterns on DashboardSales {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardSales value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardSales() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardSales value)  $default,){
final _that = this;
switch (_that) {
case _DashboardSales():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardSales value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardSales() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? asOf,  int? days,  DashboardCount? dispatched,  String? from,  DashboardOrders? orders,  DashboardCount? returns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardSales() when $default != null:
return $default(_that.asOf,_that.days,_that.dispatched,_that.from,_that.orders,_that.returns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? asOf,  int? days,  DashboardCount? dispatched,  String? from,  DashboardOrders? orders,  DashboardCount? returns)  $default,) {final _that = this;
switch (_that) {
case _DashboardSales():
return $default(_that.asOf,_that.days,_that.dispatched,_that.from,_that.orders,_that.returns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? asOf,  int? days,  DashboardCount? dispatched,  String? from,  DashboardOrders? orders,  DashboardCount? returns)?  $default,) {final _that = this;
switch (_that) {
case _DashboardSales() when $default != null:
return $default(_that.asOf,_that.days,_that.dispatched,_that.from,_that.orders,_that.returns);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardSales implements DashboardSales {
  const _DashboardSales({this.asOf, this.days, this.dispatched, this.from, this.orders, this.returns});
  factory _DashboardSales.fromJson(Map<String, dynamic> json) => _$DashboardSalesFromJson(json);

@override final  String? asOf;
@override final  int? days;
@override final  DashboardCount? dispatched;
@override final  String? from;
@override final  DashboardOrders? orders;
@override final  DashboardCount? returns;

/// Create a copy of DashboardSales
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardSalesCopyWith<_DashboardSales> get copyWith => __$DashboardSalesCopyWithImpl<_DashboardSales>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardSalesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardSales&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.days, days) || other.days == days)&&(identical(other.dispatched, dispatched) || other.dispatched == dispatched)&&(identical(other.from, from) || other.from == from)&&(identical(other.orders, orders) || other.orders == orders)&&(identical(other.returns, returns) || other.returns == returns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,days,dispatched,from,orders,returns);

@override
String toString() {
  return 'DashboardSales(asOf: $asOf, days: $days, dispatched: $dispatched, from: $from, orders: $orders, returns: $returns)';
}


}

/// @nodoc
abstract mixin class _$DashboardSalesCopyWith<$Res> implements $DashboardSalesCopyWith<$Res> {
  factory _$DashboardSalesCopyWith(_DashboardSales value, $Res Function(_DashboardSales) _then) = __$DashboardSalesCopyWithImpl;
@override @useResult
$Res call({
 String? asOf, int? days, DashboardCount? dispatched, String? from, DashboardOrders? orders, DashboardCount? returns
});


@override $DashboardCountCopyWith<$Res>? get dispatched;@override $DashboardOrdersCopyWith<$Res>? get orders;@override $DashboardCountCopyWith<$Res>? get returns;

}
/// @nodoc
class __$DashboardSalesCopyWithImpl<$Res>
    implements _$DashboardSalesCopyWith<$Res> {
  __$DashboardSalesCopyWithImpl(this._self, this._then);

  final _DashboardSales _self;
  final $Res Function(_DashboardSales) _then;

/// Create a copy of DashboardSales
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asOf = freezed,Object? days = freezed,Object? dispatched = freezed,Object? from = freezed,Object? orders = freezed,Object? returns = freezed,}) {
  return _then(_DashboardSales(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,dispatched: freezed == dispatched ? _self.dispatched : dispatched // ignore: cast_nullable_to_non_nullable
as DashboardCount?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,orders: freezed == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as DashboardOrders?,returns: freezed == returns ? _self.returns : returns // ignore: cast_nullable_to_non_nullable
as DashboardCount?,
  ));
}

/// Create a copy of DashboardSales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardCountCopyWith<$Res>? get dispatched {
    if (_self.dispatched == null) {
    return null;
  }

  return $DashboardCountCopyWith<$Res>(_self.dispatched!, (value) {
    return _then(_self.copyWith(dispatched: value));
  });
}/// Create a copy of DashboardSales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardOrdersCopyWith<$Res>? get orders {
    if (_self.orders == null) {
    return null;
  }

  return $DashboardOrdersCopyWith<$Res>(_self.orders!, (value) {
    return _then(_self.copyWith(orders: value));
  });
}/// Create a copy of DashboardSales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardCountCopyWith<$Res>? get returns {
    if (_self.returns == null) {
    return null;
  }

  return $DashboardCountCopyWith<$Res>(_self.returns!, (value) {
    return _then(_self.copyWith(returns: value));
  });
}
}

// dart format on
