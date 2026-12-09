// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_suggestion.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvoiceSuggestion {

 int? get discountAmount; String? get dispatchId; String? get dispatchNumber; int? get goodsAmount; List<InvoiceSummary>? get linkedInvoices; String? get orderId; int? get taxAmount;
/// Create a copy of InvoiceSuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceSuggestionCopyWith<InvoiceSuggestion> get copyWith => _$InvoiceSuggestionCopyWithImpl<InvoiceSuggestion>(this as InvoiceSuggestion, _$identity);

  /// Serializes this InvoiceSuggestion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceSuggestion&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.dispatchId, dispatchId) || other.dispatchId == dispatchId)&&(identical(other.dispatchNumber, dispatchNumber) || other.dispatchNumber == dispatchNumber)&&(identical(other.goodsAmount, goodsAmount) || other.goodsAmount == goodsAmount)&&const DeepCollectionEquality().equals(other.linkedInvoices, linkedInvoices)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,discountAmount,dispatchId,dispatchNumber,goodsAmount,const DeepCollectionEquality().hash(linkedInvoices),orderId,taxAmount);

@override
String toString() {
  return 'InvoiceSuggestion(discountAmount: $discountAmount, dispatchId: $dispatchId, dispatchNumber: $dispatchNumber, goodsAmount: $goodsAmount, linkedInvoices: $linkedInvoices, orderId: $orderId, taxAmount: $taxAmount)';
}


}

/// @nodoc
abstract mixin class $InvoiceSuggestionCopyWith<$Res>  {
  factory $InvoiceSuggestionCopyWith(InvoiceSuggestion value, $Res Function(InvoiceSuggestion) _then) = _$InvoiceSuggestionCopyWithImpl;
@useResult
$Res call({
 int? discountAmount, String? dispatchId, String? dispatchNumber, int? goodsAmount, List<InvoiceSummary>? linkedInvoices, String? orderId, int? taxAmount
});




}
/// @nodoc
class _$InvoiceSuggestionCopyWithImpl<$Res>
    implements $InvoiceSuggestionCopyWith<$Res> {
  _$InvoiceSuggestionCopyWithImpl(this._self, this._then);

  final InvoiceSuggestion _self;
  final $Res Function(InvoiceSuggestion) _then;

/// Create a copy of InvoiceSuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? discountAmount = freezed,Object? dispatchId = freezed,Object? dispatchNumber = freezed,Object? goodsAmount = freezed,Object? linkedInvoices = freezed,Object? orderId = freezed,Object? taxAmount = freezed,}) {
  return _then(_self.copyWith(
discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,dispatchId: freezed == dispatchId ? _self.dispatchId : dispatchId // ignore: cast_nullable_to_non_nullable
as String?,dispatchNumber: freezed == dispatchNumber ? _self.dispatchNumber : dispatchNumber // ignore: cast_nullable_to_non_nullable
as String?,goodsAmount: freezed == goodsAmount ? _self.goodsAmount : goodsAmount // ignore: cast_nullable_to_non_nullable
as int?,linkedInvoices: freezed == linkedInvoices ? _self.linkedInvoices : linkedInvoices // ignore: cast_nullable_to_non_nullable
as List<InvoiceSummary>?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvoiceSuggestion].
extension InvoiceSuggestionPatterns on InvoiceSuggestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceSuggestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceSuggestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceSuggestion value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceSuggestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceSuggestion value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceSuggestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? discountAmount,  String? dispatchId,  String? dispatchNumber,  int? goodsAmount,  List<InvoiceSummary>? linkedInvoices,  String? orderId,  int? taxAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvoiceSuggestion() when $default != null:
return $default(_that.discountAmount,_that.dispatchId,_that.dispatchNumber,_that.goodsAmount,_that.linkedInvoices,_that.orderId,_that.taxAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? discountAmount,  String? dispatchId,  String? dispatchNumber,  int? goodsAmount,  List<InvoiceSummary>? linkedInvoices,  String? orderId,  int? taxAmount)  $default,) {final _that = this;
switch (_that) {
case _InvoiceSuggestion():
return $default(_that.discountAmount,_that.dispatchId,_that.dispatchNumber,_that.goodsAmount,_that.linkedInvoices,_that.orderId,_that.taxAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? discountAmount,  String? dispatchId,  String? dispatchNumber,  int? goodsAmount,  List<InvoiceSummary>? linkedInvoices,  String? orderId,  int? taxAmount)?  $default,) {final _that = this;
switch (_that) {
case _InvoiceSuggestion() when $default != null:
return $default(_that.discountAmount,_that.dispatchId,_that.dispatchNumber,_that.goodsAmount,_that.linkedInvoices,_that.orderId,_that.taxAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvoiceSuggestion implements InvoiceSuggestion {
  const _InvoiceSuggestion({this.discountAmount, this.dispatchId, this.dispatchNumber, this.goodsAmount, final  List<InvoiceSummary>? linkedInvoices, this.orderId, this.taxAmount}): _linkedInvoices = linkedInvoices;
  factory _InvoiceSuggestion.fromJson(Map<String, dynamic> json) => _$InvoiceSuggestionFromJson(json);

@override final  int? discountAmount;
@override final  String? dispatchId;
@override final  String? dispatchNumber;
@override final  int? goodsAmount;
 final  List<InvoiceSummary>? _linkedInvoices;
@override List<InvoiceSummary>? get linkedInvoices {
  final value = _linkedInvoices;
  if (value == null) return null;
  if (_linkedInvoices is EqualUnmodifiableListView) return _linkedInvoices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? orderId;
@override final  int? taxAmount;

/// Create a copy of InvoiceSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceSuggestionCopyWith<_InvoiceSuggestion> get copyWith => __$InvoiceSuggestionCopyWithImpl<_InvoiceSuggestion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceSuggestionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceSuggestion&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.dispatchId, dispatchId) || other.dispatchId == dispatchId)&&(identical(other.dispatchNumber, dispatchNumber) || other.dispatchNumber == dispatchNumber)&&(identical(other.goodsAmount, goodsAmount) || other.goodsAmount == goodsAmount)&&const DeepCollectionEquality().equals(other._linkedInvoices, _linkedInvoices)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,discountAmount,dispatchId,dispatchNumber,goodsAmount,const DeepCollectionEquality().hash(_linkedInvoices),orderId,taxAmount);

@override
String toString() {
  return 'InvoiceSuggestion(discountAmount: $discountAmount, dispatchId: $dispatchId, dispatchNumber: $dispatchNumber, goodsAmount: $goodsAmount, linkedInvoices: $linkedInvoices, orderId: $orderId, taxAmount: $taxAmount)';
}


}

/// @nodoc
abstract mixin class _$InvoiceSuggestionCopyWith<$Res> implements $InvoiceSuggestionCopyWith<$Res> {
  factory _$InvoiceSuggestionCopyWith(_InvoiceSuggestion value, $Res Function(_InvoiceSuggestion) _then) = __$InvoiceSuggestionCopyWithImpl;
@override @useResult
$Res call({
 int? discountAmount, String? dispatchId, String? dispatchNumber, int? goodsAmount, List<InvoiceSummary>? linkedInvoices, String? orderId, int? taxAmount
});




}
/// @nodoc
class __$InvoiceSuggestionCopyWithImpl<$Res>
    implements _$InvoiceSuggestionCopyWith<$Res> {
  __$InvoiceSuggestionCopyWithImpl(this._self, this._then);

  final _InvoiceSuggestion _self;
  final $Res Function(_InvoiceSuggestion) _then;

/// Create a copy of InvoiceSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? discountAmount = freezed,Object? dispatchId = freezed,Object? dispatchNumber = freezed,Object? goodsAmount = freezed,Object? linkedInvoices = freezed,Object? orderId = freezed,Object? taxAmount = freezed,}) {
  return _then(_InvoiceSuggestion(
discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,dispatchId: freezed == dispatchId ? _self.dispatchId : dispatchId // ignore: cast_nullable_to_non_nullable
as String?,dispatchNumber: freezed == dispatchNumber ? _self.dispatchNumber : dispatchNumber // ignore: cast_nullable_to_non_nullable
as String?,goodsAmount: freezed == goodsAmount ? _self.goodsAmount : goodsAmount // ignore: cast_nullable_to_non_nullable
as int?,linkedInvoices: freezed == linkedInvoices ? _self._linkedInvoices : linkedInvoices // ignore: cast_nullable_to_non_nullable
as List<InvoiceSummary>?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
