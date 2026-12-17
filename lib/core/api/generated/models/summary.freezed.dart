// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Summary {

 String? get asOf; int? get customersOwing;/// invoices with something outstanding
 int? get openInvoices;/// outstanding on invoices due before <code>asOf</code>
 int? get overdueAmount; int? get overdueInvoices; int? get totalOutstanding;
/// Create a copy of Summary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SummaryCopyWith<Summary> get copyWith => _$SummaryCopyWithImpl<Summary>(this as Summary, _$identity);

  /// Serializes this Summary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Summary&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.customersOwing, customersOwing) || other.customersOwing == customersOwing)&&(identical(other.openInvoices, openInvoices) || other.openInvoices == openInvoices)&&(identical(other.overdueAmount, overdueAmount) || other.overdueAmount == overdueAmount)&&(identical(other.overdueInvoices, overdueInvoices) || other.overdueInvoices == overdueInvoices)&&(identical(other.totalOutstanding, totalOutstanding) || other.totalOutstanding == totalOutstanding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,customersOwing,openInvoices,overdueAmount,overdueInvoices,totalOutstanding);

@override
String toString() {
  return 'Summary(asOf: $asOf, customersOwing: $customersOwing, openInvoices: $openInvoices, overdueAmount: $overdueAmount, overdueInvoices: $overdueInvoices, totalOutstanding: $totalOutstanding)';
}


}

/// @nodoc
abstract mixin class $SummaryCopyWith<$Res>  {
  factory $SummaryCopyWith(Summary value, $Res Function(Summary) _then) = _$SummaryCopyWithImpl;
@useResult
$Res call({
 String? asOf, int? customersOwing, int? openInvoices, int? overdueAmount, int? overdueInvoices, int? totalOutstanding
});




}
/// @nodoc
class _$SummaryCopyWithImpl<$Res>
    implements $SummaryCopyWith<$Res> {
  _$SummaryCopyWithImpl(this._self, this._then);

  final Summary _self;
  final $Res Function(Summary) _then;

/// Create a copy of Summary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asOf = freezed,Object? customersOwing = freezed,Object? openInvoices = freezed,Object? overdueAmount = freezed,Object? overdueInvoices = freezed,Object? totalOutstanding = freezed,}) {
  return _then(_self.copyWith(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,customersOwing: freezed == customersOwing ? _self.customersOwing : customersOwing // ignore: cast_nullable_to_non_nullable
as int?,openInvoices: freezed == openInvoices ? _self.openInvoices : openInvoices // ignore: cast_nullable_to_non_nullable
as int?,overdueAmount: freezed == overdueAmount ? _self.overdueAmount : overdueAmount // ignore: cast_nullable_to_non_nullable
as int?,overdueInvoices: freezed == overdueInvoices ? _self.overdueInvoices : overdueInvoices // ignore: cast_nullable_to_non_nullable
as int?,totalOutstanding: freezed == totalOutstanding ? _self.totalOutstanding : totalOutstanding // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Summary].
extension SummaryPatterns on Summary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Summary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Summary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Summary value)  $default,){
final _that = this;
switch (_that) {
case _Summary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Summary value)?  $default,){
final _that = this;
switch (_that) {
case _Summary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? asOf,  int? customersOwing,  int? openInvoices,  int? overdueAmount,  int? overdueInvoices,  int? totalOutstanding)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Summary() when $default != null:
return $default(_that.asOf,_that.customersOwing,_that.openInvoices,_that.overdueAmount,_that.overdueInvoices,_that.totalOutstanding);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? asOf,  int? customersOwing,  int? openInvoices,  int? overdueAmount,  int? overdueInvoices,  int? totalOutstanding)  $default,) {final _that = this;
switch (_that) {
case _Summary():
return $default(_that.asOf,_that.customersOwing,_that.openInvoices,_that.overdueAmount,_that.overdueInvoices,_that.totalOutstanding);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? asOf,  int? customersOwing,  int? openInvoices,  int? overdueAmount,  int? overdueInvoices,  int? totalOutstanding)?  $default,) {final _that = this;
switch (_that) {
case _Summary() when $default != null:
return $default(_that.asOf,_that.customersOwing,_that.openInvoices,_that.overdueAmount,_that.overdueInvoices,_that.totalOutstanding);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Summary implements Summary {
  const _Summary({this.asOf, this.customersOwing, this.openInvoices, this.overdueAmount, this.overdueInvoices, this.totalOutstanding});
  factory _Summary.fromJson(Map<String, dynamic> json) => _$SummaryFromJson(json);

@override final  String? asOf;
@override final  int? customersOwing;
/// invoices with something outstanding
@override final  int? openInvoices;
/// outstanding on invoices due before <code>asOf</code>
@override final  int? overdueAmount;
@override final  int? overdueInvoices;
@override final  int? totalOutstanding;

/// Create a copy of Summary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SummaryCopyWith<_Summary> get copyWith => __$SummaryCopyWithImpl<_Summary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Summary&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.customersOwing, customersOwing) || other.customersOwing == customersOwing)&&(identical(other.openInvoices, openInvoices) || other.openInvoices == openInvoices)&&(identical(other.overdueAmount, overdueAmount) || other.overdueAmount == overdueAmount)&&(identical(other.overdueInvoices, overdueInvoices) || other.overdueInvoices == overdueInvoices)&&(identical(other.totalOutstanding, totalOutstanding) || other.totalOutstanding == totalOutstanding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,customersOwing,openInvoices,overdueAmount,overdueInvoices,totalOutstanding);

@override
String toString() {
  return 'Summary(asOf: $asOf, customersOwing: $customersOwing, openInvoices: $openInvoices, overdueAmount: $overdueAmount, overdueInvoices: $overdueInvoices, totalOutstanding: $totalOutstanding)';
}


}

/// @nodoc
abstract mixin class _$SummaryCopyWith<$Res> implements $SummaryCopyWith<$Res> {
  factory _$SummaryCopyWith(_Summary value, $Res Function(_Summary) _then) = __$SummaryCopyWithImpl;
@override @useResult
$Res call({
 String? asOf, int? customersOwing, int? openInvoices, int? overdueAmount, int? overdueInvoices, int? totalOutstanding
});




}
/// @nodoc
class __$SummaryCopyWithImpl<$Res>
    implements _$SummaryCopyWith<$Res> {
  __$SummaryCopyWithImpl(this._self, this._then);

  final _Summary _self;
  final $Res Function(_Summary) _then;

/// Create a copy of Summary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asOf = freezed,Object? customersOwing = freezed,Object? openInvoices = freezed,Object? overdueAmount = freezed,Object? overdueInvoices = freezed,Object? totalOutstanding = freezed,}) {
  return _then(_Summary(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,customersOwing: freezed == customersOwing ? _self.customersOwing : customersOwing // ignore: cast_nullable_to_non_nullable
as int?,openInvoices: freezed == openInvoices ? _self.openInvoices : openInvoices // ignore: cast_nullable_to_non_nullable
as int?,overdueAmount: freezed == overdueAmount ? _self.overdueAmount : overdueAmount // ignore: cast_nullable_to_non_nullable
as int?,overdueInvoices: freezed == overdueInvoices ? _self.overdueInvoices : overdueInvoices // ignore: cast_nullable_to_non_nullable
as int?,totalOutstanding: freezed == totalOutstanding ? _self.totalOutstanding : totalOutstanding // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
