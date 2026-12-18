// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_queues.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardQueues {

 int? get dispatchesPending; int? get invoicesDue; int? get ordersToConfirm; int? get overdueInvoices; int? get pricePending; int? get returnsToInspect;
/// Create a copy of DashboardQueues
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardQueuesCopyWith<DashboardQueues> get copyWith => _$DashboardQueuesCopyWithImpl<DashboardQueues>(this as DashboardQueues, _$identity);

  /// Serializes this DashboardQueues to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardQueues&&(identical(other.dispatchesPending, dispatchesPending) || other.dispatchesPending == dispatchesPending)&&(identical(other.invoicesDue, invoicesDue) || other.invoicesDue == invoicesDue)&&(identical(other.ordersToConfirm, ordersToConfirm) || other.ordersToConfirm == ordersToConfirm)&&(identical(other.overdueInvoices, overdueInvoices) || other.overdueInvoices == overdueInvoices)&&(identical(other.pricePending, pricePending) || other.pricePending == pricePending)&&(identical(other.returnsToInspect, returnsToInspect) || other.returnsToInspect == returnsToInspect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dispatchesPending,invoicesDue,ordersToConfirm,overdueInvoices,pricePending,returnsToInspect);

@override
String toString() {
  return 'DashboardQueues(dispatchesPending: $dispatchesPending, invoicesDue: $invoicesDue, ordersToConfirm: $ordersToConfirm, overdueInvoices: $overdueInvoices, pricePending: $pricePending, returnsToInspect: $returnsToInspect)';
}


}

/// @nodoc
abstract mixin class $DashboardQueuesCopyWith<$Res>  {
  factory $DashboardQueuesCopyWith(DashboardQueues value, $Res Function(DashboardQueues) _then) = _$DashboardQueuesCopyWithImpl;
@useResult
$Res call({
 int? dispatchesPending, int? invoicesDue, int? ordersToConfirm, int? overdueInvoices, int? pricePending, int? returnsToInspect
});




}
/// @nodoc
class _$DashboardQueuesCopyWithImpl<$Res>
    implements $DashboardQueuesCopyWith<$Res> {
  _$DashboardQueuesCopyWithImpl(this._self, this._then);

  final DashboardQueues _self;
  final $Res Function(DashboardQueues) _then;

/// Create a copy of DashboardQueues
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dispatchesPending = freezed,Object? invoicesDue = freezed,Object? ordersToConfirm = freezed,Object? overdueInvoices = freezed,Object? pricePending = freezed,Object? returnsToInspect = freezed,}) {
  return _then(_self.copyWith(
dispatchesPending: freezed == dispatchesPending ? _self.dispatchesPending : dispatchesPending // ignore: cast_nullable_to_non_nullable
as int?,invoicesDue: freezed == invoicesDue ? _self.invoicesDue : invoicesDue // ignore: cast_nullable_to_non_nullable
as int?,ordersToConfirm: freezed == ordersToConfirm ? _self.ordersToConfirm : ordersToConfirm // ignore: cast_nullable_to_non_nullable
as int?,overdueInvoices: freezed == overdueInvoices ? _self.overdueInvoices : overdueInvoices // ignore: cast_nullable_to_non_nullable
as int?,pricePending: freezed == pricePending ? _self.pricePending : pricePending // ignore: cast_nullable_to_non_nullable
as int?,returnsToInspect: freezed == returnsToInspect ? _self.returnsToInspect : returnsToInspect // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardQueues].
extension DashboardQueuesPatterns on DashboardQueues {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardQueues value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardQueues() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardQueues value)  $default,){
final _that = this;
switch (_that) {
case _DashboardQueues():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardQueues value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardQueues() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? dispatchesPending,  int? invoicesDue,  int? ordersToConfirm,  int? overdueInvoices,  int? pricePending,  int? returnsToInspect)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardQueues() when $default != null:
return $default(_that.dispatchesPending,_that.invoicesDue,_that.ordersToConfirm,_that.overdueInvoices,_that.pricePending,_that.returnsToInspect);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? dispatchesPending,  int? invoicesDue,  int? ordersToConfirm,  int? overdueInvoices,  int? pricePending,  int? returnsToInspect)  $default,) {final _that = this;
switch (_that) {
case _DashboardQueues():
return $default(_that.dispatchesPending,_that.invoicesDue,_that.ordersToConfirm,_that.overdueInvoices,_that.pricePending,_that.returnsToInspect);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? dispatchesPending,  int? invoicesDue,  int? ordersToConfirm,  int? overdueInvoices,  int? pricePending,  int? returnsToInspect)?  $default,) {final _that = this;
switch (_that) {
case _DashboardQueues() when $default != null:
return $default(_that.dispatchesPending,_that.invoicesDue,_that.ordersToConfirm,_that.overdueInvoices,_that.pricePending,_that.returnsToInspect);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardQueues implements DashboardQueues {
  const _DashboardQueues({this.dispatchesPending, this.invoicesDue, this.ordersToConfirm, this.overdueInvoices, this.pricePending, this.returnsToInspect});
  factory _DashboardQueues.fromJson(Map<String, dynamic> json) => _$DashboardQueuesFromJson(json);

@override final  int? dispatchesPending;
@override final  int? invoicesDue;
@override final  int? ordersToConfirm;
@override final  int? overdueInvoices;
@override final  int? pricePending;
@override final  int? returnsToInspect;

/// Create a copy of DashboardQueues
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardQueuesCopyWith<_DashboardQueues> get copyWith => __$DashboardQueuesCopyWithImpl<_DashboardQueues>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardQueuesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardQueues&&(identical(other.dispatchesPending, dispatchesPending) || other.dispatchesPending == dispatchesPending)&&(identical(other.invoicesDue, invoicesDue) || other.invoicesDue == invoicesDue)&&(identical(other.ordersToConfirm, ordersToConfirm) || other.ordersToConfirm == ordersToConfirm)&&(identical(other.overdueInvoices, overdueInvoices) || other.overdueInvoices == overdueInvoices)&&(identical(other.pricePending, pricePending) || other.pricePending == pricePending)&&(identical(other.returnsToInspect, returnsToInspect) || other.returnsToInspect == returnsToInspect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dispatchesPending,invoicesDue,ordersToConfirm,overdueInvoices,pricePending,returnsToInspect);

@override
String toString() {
  return 'DashboardQueues(dispatchesPending: $dispatchesPending, invoicesDue: $invoicesDue, ordersToConfirm: $ordersToConfirm, overdueInvoices: $overdueInvoices, pricePending: $pricePending, returnsToInspect: $returnsToInspect)';
}


}

/// @nodoc
abstract mixin class _$DashboardQueuesCopyWith<$Res> implements $DashboardQueuesCopyWith<$Res> {
  factory _$DashboardQueuesCopyWith(_DashboardQueues value, $Res Function(_DashboardQueues) _then) = __$DashboardQueuesCopyWithImpl;
@override @useResult
$Res call({
 int? dispatchesPending, int? invoicesDue, int? ordersToConfirm, int? overdueInvoices, int? pricePending, int? returnsToInspect
});




}
/// @nodoc
class __$DashboardQueuesCopyWithImpl<$Res>
    implements _$DashboardQueuesCopyWith<$Res> {
  __$DashboardQueuesCopyWithImpl(this._self, this._then);

  final _DashboardQueues _self;
  final $Res Function(_DashboardQueues) _then;

/// Create a copy of DashboardQueues
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dispatchesPending = freezed,Object? invoicesDue = freezed,Object? ordersToConfirm = freezed,Object? overdueInvoices = freezed,Object? pricePending = freezed,Object? returnsToInspect = freezed,}) {
  return _then(_DashboardQueues(
dispatchesPending: freezed == dispatchesPending ? _self.dispatchesPending : dispatchesPending // ignore: cast_nullable_to_non_nullable
as int?,invoicesDue: freezed == invoicesDue ? _self.invoicesDue : invoicesDue // ignore: cast_nullable_to_non_nullable
as int?,ordersToConfirm: freezed == ordersToConfirm ? _self.ordersToConfirm : ordersToConfirm // ignore: cast_nullable_to_non_nullable
as int?,overdueInvoices: freezed == overdueInvoices ? _self.overdueInvoices : overdueInvoices // ignore: cast_nullable_to_non_nullable
as int?,pricePending: freezed == pricePending ? _self.pricePending : pricePending // ignore: cast_nullable_to_non_nullable
as int?,returnsToInspect: freezed == returnsToInspect ? _self.returnsToInspect : returnsToInspect // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
