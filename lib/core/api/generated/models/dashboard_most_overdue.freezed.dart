// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_most_overdue.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardMostOverdue {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get amount; String? get customerId; String? get customerName;
/// Create a copy of DashboardMostOverdue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardMostOverdueCopyWith<DashboardMostOverdue> get copyWith => _$DashboardMostOverdueCopyWithImpl<DashboardMostOverdue>(this as DashboardMostOverdue, _$identity);

  /// Serializes this DashboardMostOverdue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardMostOverdue&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,customerId,customerName);

@override
String toString() {
  return 'DashboardMostOverdue(amount: $amount, customerId: $customerId, customerName: $customerName)';
}


}

/// @nodoc
abstract mixin class $DashboardMostOverdueCopyWith<$Res>  {
  factory $DashboardMostOverdueCopyWith(DashboardMostOverdue value, $Res Function(DashboardMostOverdue) _then) = _$DashboardMostOverdueCopyWithImpl;
@useResult
$Res call({
 String? amount, String? customerId, String? customerName
});




}
/// @nodoc
class _$DashboardMostOverdueCopyWithImpl<$Res>
    implements $DashboardMostOverdueCopyWith<$Res> {
  _$DashboardMostOverdueCopyWithImpl(this._self, this._then);

  final DashboardMostOverdue _self;
  final $Res Function(DashboardMostOverdue) _then;

/// Create a copy of DashboardMostOverdue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? customerId = freezed,Object? customerName = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardMostOverdue].
extension DashboardMostOverduePatterns on DashboardMostOverdue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardMostOverdue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardMostOverdue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardMostOverdue value)  $default,){
final _that = this;
switch (_that) {
case _DashboardMostOverdue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardMostOverdue value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardMostOverdue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? amount,  String? customerId,  String? customerName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardMostOverdue() when $default != null:
return $default(_that.amount,_that.customerId,_that.customerName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? amount,  String? customerId,  String? customerName)  $default,) {final _that = this;
switch (_that) {
case _DashboardMostOverdue():
return $default(_that.amount,_that.customerId,_that.customerName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? amount,  String? customerId,  String? customerName)?  $default,) {final _that = this;
switch (_that) {
case _DashboardMostOverdue() when $default != null:
return $default(_that.amount,_that.customerId,_that.customerName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardMostOverdue implements DashboardMostOverdue {
  const _DashboardMostOverdue({this.amount, this.customerId, this.customerName});
  factory _DashboardMostOverdue.fromJson(Map<String, dynamic> json) => _$DashboardMostOverdueFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? amount;
@override final  String? customerId;
@override final  String? customerName;

/// Create a copy of DashboardMostOverdue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardMostOverdueCopyWith<_DashboardMostOverdue> get copyWith => __$DashboardMostOverdueCopyWithImpl<_DashboardMostOverdue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardMostOverdueToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardMostOverdue&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,customerId,customerName);

@override
String toString() {
  return 'DashboardMostOverdue(amount: $amount, customerId: $customerId, customerName: $customerName)';
}


}

/// @nodoc
abstract mixin class _$DashboardMostOverdueCopyWith<$Res> implements $DashboardMostOverdueCopyWith<$Res> {
  factory _$DashboardMostOverdueCopyWith(_DashboardMostOverdue value, $Res Function(_DashboardMostOverdue) _then) = __$DashboardMostOverdueCopyWithImpl;
@override @useResult
$Res call({
 String? amount, String? customerId, String? customerName
});




}
/// @nodoc
class __$DashboardMostOverdueCopyWithImpl<$Res>
    implements _$DashboardMostOverdueCopyWith<$Res> {
  __$DashboardMostOverdueCopyWithImpl(this._self, this._then);

  final _DashboardMostOverdue _self;
  final $Res Function(_DashboardMostOverdue) _then;

/// Create a copy of DashboardMostOverdue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? customerId = freezed,Object? customerName = freezed,}) {
  return _then(_DashboardMostOverdue(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
