// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_home.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardHome {

 String? get asOf; DashboardCustomerPayments? get customerPayments; int? get days; String? get from; DashboardInventory? get inventory; DashboardQueues? get queues;
/// Create a copy of DashboardHome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardHomeCopyWith<DashboardHome> get copyWith => _$DashboardHomeCopyWithImpl<DashboardHome>(this as DashboardHome, _$identity);

  /// Serializes this DashboardHome to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardHome&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.customerPayments, customerPayments) || other.customerPayments == customerPayments)&&(identical(other.days, days) || other.days == days)&&(identical(other.from, from) || other.from == from)&&(identical(other.inventory, inventory) || other.inventory == inventory)&&(identical(other.queues, queues) || other.queues == queues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,customerPayments,days,from,inventory,queues);

@override
String toString() {
  return 'DashboardHome(asOf: $asOf, customerPayments: $customerPayments, days: $days, from: $from, inventory: $inventory, queues: $queues)';
}


}

/// @nodoc
abstract mixin class $DashboardHomeCopyWith<$Res>  {
  factory $DashboardHomeCopyWith(DashboardHome value, $Res Function(DashboardHome) _then) = _$DashboardHomeCopyWithImpl;
@useResult
$Res call({
 String? asOf, DashboardCustomerPayments? customerPayments, int? days, String? from, DashboardInventory? inventory, DashboardQueues? queues
});


$DashboardCustomerPaymentsCopyWith<$Res>? get customerPayments;$DashboardInventoryCopyWith<$Res>? get inventory;$DashboardQueuesCopyWith<$Res>? get queues;

}
/// @nodoc
class _$DashboardHomeCopyWithImpl<$Res>
    implements $DashboardHomeCopyWith<$Res> {
  _$DashboardHomeCopyWithImpl(this._self, this._then);

  final DashboardHome _self;
  final $Res Function(DashboardHome) _then;

/// Create a copy of DashboardHome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asOf = freezed,Object? customerPayments = freezed,Object? days = freezed,Object? from = freezed,Object? inventory = freezed,Object? queues = freezed,}) {
  return _then(_self.copyWith(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,customerPayments: freezed == customerPayments ? _self.customerPayments : customerPayments // ignore: cast_nullable_to_non_nullable
as DashboardCustomerPayments?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,inventory: freezed == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as DashboardInventory?,queues: freezed == queues ? _self.queues : queues // ignore: cast_nullable_to_non_nullable
as DashboardQueues?,
  ));
}
/// Create a copy of DashboardHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardCustomerPaymentsCopyWith<$Res>? get customerPayments {
    if (_self.customerPayments == null) {
    return null;
  }

  return $DashboardCustomerPaymentsCopyWith<$Res>(_self.customerPayments!, (value) {
    return _then(_self.copyWith(customerPayments: value));
  });
}/// Create a copy of DashboardHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardInventoryCopyWith<$Res>? get inventory {
    if (_self.inventory == null) {
    return null;
  }

  return $DashboardInventoryCopyWith<$Res>(_self.inventory!, (value) {
    return _then(_self.copyWith(inventory: value));
  });
}/// Create a copy of DashboardHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardQueuesCopyWith<$Res>? get queues {
    if (_self.queues == null) {
    return null;
  }

  return $DashboardQueuesCopyWith<$Res>(_self.queues!, (value) {
    return _then(_self.copyWith(queues: value));
  });
}
}


/// Adds pattern-matching-related methods to [DashboardHome].
extension DashboardHomePatterns on DashboardHome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardHome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardHome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardHome value)  $default,){
final _that = this;
switch (_that) {
case _DashboardHome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardHome value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardHome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? asOf,  DashboardCustomerPayments? customerPayments,  int? days,  String? from,  DashboardInventory? inventory,  DashboardQueues? queues)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardHome() when $default != null:
return $default(_that.asOf,_that.customerPayments,_that.days,_that.from,_that.inventory,_that.queues);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? asOf,  DashboardCustomerPayments? customerPayments,  int? days,  String? from,  DashboardInventory? inventory,  DashboardQueues? queues)  $default,) {final _that = this;
switch (_that) {
case _DashboardHome():
return $default(_that.asOf,_that.customerPayments,_that.days,_that.from,_that.inventory,_that.queues);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? asOf,  DashboardCustomerPayments? customerPayments,  int? days,  String? from,  DashboardInventory? inventory,  DashboardQueues? queues)?  $default,) {final _that = this;
switch (_that) {
case _DashboardHome() when $default != null:
return $default(_that.asOf,_that.customerPayments,_that.days,_that.from,_that.inventory,_that.queues);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardHome implements DashboardHome {
  const _DashboardHome({this.asOf, this.customerPayments, this.days, this.from, this.inventory, this.queues});
  factory _DashboardHome.fromJson(Map<String, dynamic> json) => _$DashboardHomeFromJson(json);

@override final  String? asOf;
@override final  DashboardCustomerPayments? customerPayments;
@override final  int? days;
@override final  String? from;
@override final  DashboardInventory? inventory;
@override final  DashboardQueues? queues;

/// Create a copy of DashboardHome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardHomeCopyWith<_DashboardHome> get copyWith => __$DashboardHomeCopyWithImpl<_DashboardHome>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardHomeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardHome&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.customerPayments, customerPayments) || other.customerPayments == customerPayments)&&(identical(other.days, days) || other.days == days)&&(identical(other.from, from) || other.from == from)&&(identical(other.inventory, inventory) || other.inventory == inventory)&&(identical(other.queues, queues) || other.queues == queues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,customerPayments,days,from,inventory,queues);

@override
String toString() {
  return 'DashboardHome(asOf: $asOf, customerPayments: $customerPayments, days: $days, from: $from, inventory: $inventory, queues: $queues)';
}


}

/// @nodoc
abstract mixin class _$DashboardHomeCopyWith<$Res> implements $DashboardHomeCopyWith<$Res> {
  factory _$DashboardHomeCopyWith(_DashboardHome value, $Res Function(_DashboardHome) _then) = __$DashboardHomeCopyWithImpl;
@override @useResult
$Res call({
 String? asOf, DashboardCustomerPayments? customerPayments, int? days, String? from, DashboardInventory? inventory, DashboardQueues? queues
});


@override $DashboardCustomerPaymentsCopyWith<$Res>? get customerPayments;@override $DashboardInventoryCopyWith<$Res>? get inventory;@override $DashboardQueuesCopyWith<$Res>? get queues;

}
/// @nodoc
class __$DashboardHomeCopyWithImpl<$Res>
    implements _$DashboardHomeCopyWith<$Res> {
  __$DashboardHomeCopyWithImpl(this._self, this._then);

  final _DashboardHome _self;
  final $Res Function(_DashboardHome) _then;

/// Create a copy of DashboardHome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asOf = freezed,Object? customerPayments = freezed,Object? days = freezed,Object? from = freezed,Object? inventory = freezed,Object? queues = freezed,}) {
  return _then(_DashboardHome(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,customerPayments: freezed == customerPayments ? _self.customerPayments : customerPayments // ignore: cast_nullable_to_non_nullable
as DashboardCustomerPayments?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,inventory: freezed == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as DashboardInventory?,queues: freezed == queues ? _self.queues : queues // ignore: cast_nullable_to_non_nullable
as DashboardQueues?,
  ));
}

/// Create a copy of DashboardHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardCustomerPaymentsCopyWith<$Res>? get customerPayments {
    if (_self.customerPayments == null) {
    return null;
  }

  return $DashboardCustomerPaymentsCopyWith<$Res>(_self.customerPayments!, (value) {
    return _then(_self.copyWith(customerPayments: value));
  });
}/// Create a copy of DashboardHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardInventoryCopyWith<$Res>? get inventory {
    if (_self.inventory == null) {
    return null;
  }

  return $DashboardInventoryCopyWith<$Res>(_self.inventory!, (value) {
    return _then(_self.copyWith(inventory: value));
  });
}/// Create a copy of DashboardHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardQueuesCopyWith<$Res>? get queues {
    if (_self.queues == null) {
    return null;
  }

  return $DashboardQueuesCopyWith<$Res>(_self.queues!, (value) {
    return _then(_self.copyWith(queues: value));
  });
}
}

// dart format on
