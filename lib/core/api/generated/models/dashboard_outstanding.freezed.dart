// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_outstanding.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardOutstanding {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get overdue; int? get overdueInvoices;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get total;
/// Create a copy of DashboardOutstanding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardOutstandingCopyWith<DashboardOutstanding> get copyWith => _$DashboardOutstandingCopyWithImpl<DashboardOutstanding>(this as DashboardOutstanding, _$identity);

  /// Serializes this DashboardOutstanding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardOutstanding&&(identical(other.overdue, overdue) || other.overdue == overdue)&&(identical(other.overdueInvoices, overdueInvoices) || other.overdueInvoices == overdueInvoices)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,overdue,overdueInvoices,total);

@override
String toString() {
  return 'DashboardOutstanding(overdue: $overdue, overdueInvoices: $overdueInvoices, total: $total)';
}


}

/// @nodoc
abstract mixin class $DashboardOutstandingCopyWith<$Res>  {
  factory $DashboardOutstandingCopyWith(DashboardOutstanding value, $Res Function(DashboardOutstanding) _then) = _$DashboardOutstandingCopyWithImpl;
@useResult
$Res call({
 String? overdue, int? overdueInvoices, String? total
});




}
/// @nodoc
class _$DashboardOutstandingCopyWithImpl<$Res>
    implements $DashboardOutstandingCopyWith<$Res> {
  _$DashboardOutstandingCopyWithImpl(this._self, this._then);

  final DashboardOutstanding _self;
  final $Res Function(DashboardOutstanding) _then;

/// Create a copy of DashboardOutstanding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? overdue = freezed,Object? overdueInvoices = freezed,Object? total = freezed,}) {
  return _then(_self.copyWith(
overdue: freezed == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as String?,overdueInvoices: freezed == overdueInvoices ? _self.overdueInvoices : overdueInvoices // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardOutstanding].
extension DashboardOutstandingPatterns on DashboardOutstanding {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardOutstanding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardOutstanding() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardOutstanding value)  $default,){
final _that = this;
switch (_that) {
case _DashboardOutstanding():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardOutstanding value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardOutstanding() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? overdue,  int? overdueInvoices,  String? total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardOutstanding() when $default != null:
return $default(_that.overdue,_that.overdueInvoices,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? overdue,  int? overdueInvoices,  String? total)  $default,) {final _that = this;
switch (_that) {
case _DashboardOutstanding():
return $default(_that.overdue,_that.overdueInvoices,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? overdue,  int? overdueInvoices,  String? total)?  $default,) {final _that = this;
switch (_that) {
case _DashboardOutstanding() when $default != null:
return $default(_that.overdue,_that.overdueInvoices,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardOutstanding implements DashboardOutstanding {
  const _DashboardOutstanding({this.overdue, this.overdueInvoices, this.total});
  factory _DashboardOutstanding.fromJson(Map<String, dynamic> json) => _$DashboardOutstandingFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? overdue;
@override final  int? overdueInvoices;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? total;

/// Create a copy of DashboardOutstanding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardOutstandingCopyWith<_DashboardOutstanding> get copyWith => __$DashboardOutstandingCopyWithImpl<_DashboardOutstanding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardOutstandingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardOutstanding&&(identical(other.overdue, overdue) || other.overdue == overdue)&&(identical(other.overdueInvoices, overdueInvoices) || other.overdueInvoices == overdueInvoices)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,overdue,overdueInvoices,total);

@override
String toString() {
  return 'DashboardOutstanding(overdue: $overdue, overdueInvoices: $overdueInvoices, total: $total)';
}


}

/// @nodoc
abstract mixin class _$DashboardOutstandingCopyWith<$Res> implements $DashboardOutstandingCopyWith<$Res> {
  factory _$DashboardOutstandingCopyWith(_DashboardOutstanding value, $Res Function(_DashboardOutstanding) _then) = __$DashboardOutstandingCopyWithImpl;
@override @useResult
$Res call({
 String? overdue, int? overdueInvoices, String? total
});




}
/// @nodoc
class __$DashboardOutstandingCopyWithImpl<$Res>
    implements _$DashboardOutstandingCopyWith<$Res> {
  __$DashboardOutstandingCopyWithImpl(this._self, this._then);

  final _DashboardOutstanding _self;
  final $Res Function(_DashboardOutstanding) _then;

/// Create a copy of DashboardOutstanding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? overdue = freezed,Object? overdueInvoices = freezed,Object? total = freezed,}) {
  return _then(_DashboardOutstanding(
overdue: freezed == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as String?,overdueInvoices: freezed == overdueInvoices ? _self.overdueInvoices : overdueInvoices // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
