// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_payments.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardPayments {

 String? get asOf; int? get days; String? get from; DashboardMostOverdue? get mostOverdue; DashboardOutstanding? get outstanding; DashboardReceived? get received;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get unappliedTotal;
/// Create a copy of DashboardPayments
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardPaymentsCopyWith<DashboardPayments> get copyWith => _$DashboardPaymentsCopyWithImpl<DashboardPayments>(this as DashboardPayments, _$identity);

  /// Serializes this DashboardPayments to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardPayments&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.days, days) || other.days == days)&&(identical(other.from, from) || other.from == from)&&(identical(other.mostOverdue, mostOverdue) || other.mostOverdue == mostOverdue)&&(identical(other.outstanding, outstanding) || other.outstanding == outstanding)&&(identical(other.received, received) || other.received == received)&&(identical(other.unappliedTotal, unappliedTotal) || other.unappliedTotal == unappliedTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,days,from,mostOverdue,outstanding,received,unappliedTotal);

@override
String toString() {
  return 'DashboardPayments(asOf: $asOf, days: $days, from: $from, mostOverdue: $mostOverdue, outstanding: $outstanding, received: $received, unappliedTotal: $unappliedTotal)';
}


}

/// @nodoc
abstract mixin class $DashboardPaymentsCopyWith<$Res>  {
  factory $DashboardPaymentsCopyWith(DashboardPayments value, $Res Function(DashboardPayments) _then) = _$DashboardPaymentsCopyWithImpl;
@useResult
$Res call({
 String? asOf, int? days, String? from, DashboardMostOverdue? mostOverdue, DashboardOutstanding? outstanding, DashboardReceived? received, String? unappliedTotal
});


$DashboardMostOverdueCopyWith<$Res>? get mostOverdue;$DashboardOutstandingCopyWith<$Res>? get outstanding;$DashboardReceivedCopyWith<$Res>? get received;

}
/// @nodoc
class _$DashboardPaymentsCopyWithImpl<$Res>
    implements $DashboardPaymentsCopyWith<$Res> {
  _$DashboardPaymentsCopyWithImpl(this._self, this._then);

  final DashboardPayments _self;
  final $Res Function(DashboardPayments) _then;

/// Create a copy of DashboardPayments
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asOf = freezed,Object? days = freezed,Object? from = freezed,Object? mostOverdue = freezed,Object? outstanding = freezed,Object? received = freezed,Object? unappliedTotal = freezed,}) {
  return _then(_self.copyWith(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,mostOverdue: freezed == mostOverdue ? _self.mostOverdue : mostOverdue // ignore: cast_nullable_to_non_nullable
as DashboardMostOverdue?,outstanding: freezed == outstanding ? _self.outstanding : outstanding // ignore: cast_nullable_to_non_nullable
as DashboardOutstanding?,received: freezed == received ? _self.received : received // ignore: cast_nullable_to_non_nullable
as DashboardReceived?,unappliedTotal: freezed == unappliedTotal ? _self.unappliedTotal : unappliedTotal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of DashboardPayments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardMostOverdueCopyWith<$Res>? get mostOverdue {
    if (_self.mostOverdue == null) {
    return null;
  }

  return $DashboardMostOverdueCopyWith<$Res>(_self.mostOverdue!, (value) {
    return _then(_self.copyWith(mostOverdue: value));
  });
}/// Create a copy of DashboardPayments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardOutstandingCopyWith<$Res>? get outstanding {
    if (_self.outstanding == null) {
    return null;
  }

  return $DashboardOutstandingCopyWith<$Res>(_self.outstanding!, (value) {
    return _then(_self.copyWith(outstanding: value));
  });
}/// Create a copy of DashboardPayments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardReceivedCopyWith<$Res>? get received {
    if (_self.received == null) {
    return null;
  }

  return $DashboardReceivedCopyWith<$Res>(_self.received!, (value) {
    return _then(_self.copyWith(received: value));
  });
}
}


/// Adds pattern-matching-related methods to [DashboardPayments].
extension DashboardPaymentsPatterns on DashboardPayments {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardPayments value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardPayments() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardPayments value)  $default,){
final _that = this;
switch (_that) {
case _DashboardPayments():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardPayments value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardPayments() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? asOf,  int? days,  String? from,  DashboardMostOverdue? mostOverdue,  DashboardOutstanding? outstanding,  DashboardReceived? received,  String? unappliedTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardPayments() when $default != null:
return $default(_that.asOf,_that.days,_that.from,_that.mostOverdue,_that.outstanding,_that.received,_that.unappliedTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? asOf,  int? days,  String? from,  DashboardMostOverdue? mostOverdue,  DashboardOutstanding? outstanding,  DashboardReceived? received,  String? unappliedTotal)  $default,) {final _that = this;
switch (_that) {
case _DashboardPayments():
return $default(_that.asOf,_that.days,_that.from,_that.mostOverdue,_that.outstanding,_that.received,_that.unappliedTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? asOf,  int? days,  String? from,  DashboardMostOverdue? mostOverdue,  DashboardOutstanding? outstanding,  DashboardReceived? received,  String? unappliedTotal)?  $default,) {final _that = this;
switch (_that) {
case _DashboardPayments() when $default != null:
return $default(_that.asOf,_that.days,_that.from,_that.mostOverdue,_that.outstanding,_that.received,_that.unappliedTotal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardPayments implements DashboardPayments {
  const _DashboardPayments({this.asOf, this.days, this.from, this.mostOverdue, this.outstanding, this.received, this.unappliedTotal});
  factory _DashboardPayments.fromJson(Map<String, dynamic> json) => _$DashboardPaymentsFromJson(json);

@override final  String? asOf;
@override final  int? days;
@override final  String? from;
@override final  DashboardMostOverdue? mostOverdue;
@override final  DashboardOutstanding? outstanding;
@override final  DashboardReceived? received;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? unappliedTotal;

/// Create a copy of DashboardPayments
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardPaymentsCopyWith<_DashboardPayments> get copyWith => __$DashboardPaymentsCopyWithImpl<_DashboardPayments>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardPaymentsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardPayments&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.days, days) || other.days == days)&&(identical(other.from, from) || other.from == from)&&(identical(other.mostOverdue, mostOverdue) || other.mostOverdue == mostOverdue)&&(identical(other.outstanding, outstanding) || other.outstanding == outstanding)&&(identical(other.received, received) || other.received == received)&&(identical(other.unappliedTotal, unappliedTotal) || other.unappliedTotal == unappliedTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,days,from,mostOverdue,outstanding,received,unappliedTotal);

@override
String toString() {
  return 'DashboardPayments(asOf: $asOf, days: $days, from: $from, mostOverdue: $mostOverdue, outstanding: $outstanding, received: $received, unappliedTotal: $unappliedTotal)';
}


}

/// @nodoc
abstract mixin class _$DashboardPaymentsCopyWith<$Res> implements $DashboardPaymentsCopyWith<$Res> {
  factory _$DashboardPaymentsCopyWith(_DashboardPayments value, $Res Function(_DashboardPayments) _then) = __$DashboardPaymentsCopyWithImpl;
@override @useResult
$Res call({
 String? asOf, int? days, String? from, DashboardMostOverdue? mostOverdue, DashboardOutstanding? outstanding, DashboardReceived? received, String? unappliedTotal
});


@override $DashboardMostOverdueCopyWith<$Res>? get mostOverdue;@override $DashboardOutstandingCopyWith<$Res>? get outstanding;@override $DashboardReceivedCopyWith<$Res>? get received;

}
/// @nodoc
class __$DashboardPaymentsCopyWithImpl<$Res>
    implements _$DashboardPaymentsCopyWith<$Res> {
  __$DashboardPaymentsCopyWithImpl(this._self, this._then);

  final _DashboardPayments _self;
  final $Res Function(_DashboardPayments) _then;

/// Create a copy of DashboardPayments
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asOf = freezed,Object? days = freezed,Object? from = freezed,Object? mostOverdue = freezed,Object? outstanding = freezed,Object? received = freezed,Object? unappliedTotal = freezed,}) {
  return _then(_DashboardPayments(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,mostOverdue: freezed == mostOverdue ? _self.mostOverdue : mostOverdue // ignore: cast_nullable_to_non_nullable
as DashboardMostOverdue?,outstanding: freezed == outstanding ? _self.outstanding : outstanding // ignore: cast_nullable_to_non_nullable
as DashboardOutstanding?,received: freezed == received ? _self.received : received // ignore: cast_nullable_to_non_nullable
as DashboardReceived?,unappliedTotal: freezed == unappliedTotal ? _self.unappliedTotal : unappliedTotal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of DashboardPayments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardMostOverdueCopyWith<$Res>? get mostOverdue {
    if (_self.mostOverdue == null) {
    return null;
  }

  return $DashboardMostOverdueCopyWith<$Res>(_self.mostOverdue!, (value) {
    return _then(_self.copyWith(mostOverdue: value));
  });
}/// Create a copy of DashboardPayments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardOutstandingCopyWith<$Res>? get outstanding {
    if (_self.outstanding == null) {
    return null;
  }

  return $DashboardOutstandingCopyWith<$Res>(_self.outstanding!, (value) {
    return _then(_self.copyWith(outstanding: value));
  });
}/// Create a copy of DashboardPayments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardReceivedCopyWith<$Res>? get received {
    if (_self.received == null) {
    return null;
  }

  return $DashboardReceivedCopyWith<$Res>(_self.received!, (value) {
    return _then(_self.copyWith(received: value));
  });
}
}

// dart format on
