// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cancellation_line_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CancellationLineView {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get baseQuantity; String? get orderLineId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity; String? get unit;
/// Create a copy of CancellationLineView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancellationLineViewCopyWith<CancellationLineView> get copyWith => _$CancellationLineViewCopyWithImpl<CancellationLineView>(this as CancellationLineView, _$identity);

  /// Serializes this CancellationLineView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancellationLineView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.orderLineId, orderLineId) || other.orderLineId == orderLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,orderLineId,quantity,unit);

@override
String toString() {
  return 'CancellationLineView(baseQuantity: $baseQuantity, orderLineId: $orderLineId, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $CancellationLineViewCopyWith<$Res>  {
  factory $CancellationLineViewCopyWith(CancellationLineView value, $Res Function(CancellationLineView) _then) = _$CancellationLineViewCopyWithImpl;
@useResult
$Res call({
 String? baseQuantity, String? orderLineId, String? quantity, String? unit
});




}
/// @nodoc
class _$CancellationLineViewCopyWithImpl<$Res>
    implements $CancellationLineViewCopyWith<$Res> {
  _$CancellationLineViewCopyWithImpl(this._self, this._then);

  final CancellationLineView _self;
  final $Res Function(CancellationLineView) _then;

/// Create a copy of CancellationLineView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseQuantity = freezed,Object? orderLineId = freezed,Object? quantity = freezed,Object? unit = freezed,}) {
  return _then(_self.copyWith(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,orderLineId: freezed == orderLineId ? _self.orderLineId : orderLineId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CancellationLineView].
extension CancellationLineViewPatterns on CancellationLineView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CancellationLineView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CancellationLineView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CancellationLineView value)  $default,){
final _that = this;
switch (_that) {
case _CancellationLineView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CancellationLineView value)?  $default,){
final _that = this;
switch (_that) {
case _CancellationLineView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? baseQuantity,  String? orderLineId,  String? quantity,  String? unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CancellationLineView() when $default != null:
return $default(_that.baseQuantity,_that.orderLineId,_that.quantity,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? baseQuantity,  String? orderLineId,  String? quantity,  String? unit)  $default,) {final _that = this;
switch (_that) {
case _CancellationLineView():
return $default(_that.baseQuantity,_that.orderLineId,_that.quantity,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? baseQuantity,  String? orderLineId,  String? quantity,  String? unit)?  $default,) {final _that = this;
switch (_that) {
case _CancellationLineView() when $default != null:
return $default(_that.baseQuantity,_that.orderLineId,_that.quantity,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CancellationLineView implements CancellationLineView {
  const _CancellationLineView({this.baseQuantity, this.orderLineId, this.quantity, this.unit});
  factory _CancellationLineView.fromJson(Map<String, dynamic> json) => _$CancellationLineViewFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? baseQuantity;
@override final  String? orderLineId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
@override final  String? unit;

/// Create a copy of CancellationLineView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancellationLineViewCopyWith<_CancellationLineView> get copyWith => __$CancellationLineViewCopyWithImpl<_CancellationLineView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CancellationLineViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancellationLineView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.orderLineId, orderLineId) || other.orderLineId == orderLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,orderLineId,quantity,unit);

@override
String toString() {
  return 'CancellationLineView(baseQuantity: $baseQuantity, orderLineId: $orderLineId, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$CancellationLineViewCopyWith<$Res> implements $CancellationLineViewCopyWith<$Res> {
  factory _$CancellationLineViewCopyWith(_CancellationLineView value, $Res Function(_CancellationLineView) _then) = __$CancellationLineViewCopyWithImpl;
@override @useResult
$Res call({
 String? baseQuantity, String? orderLineId, String? quantity, String? unit
});




}
/// @nodoc
class __$CancellationLineViewCopyWithImpl<$Res>
    implements _$CancellationLineViewCopyWith<$Res> {
  __$CancellationLineViewCopyWithImpl(this._self, this._then);

  final _CancellationLineView _self;
  final $Res Function(_CancellationLineView) _then;

/// Create a copy of CancellationLineView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseQuantity = freezed,Object? orderLineId = freezed,Object? quantity = freezed,Object? unit = freezed,}) {
  return _then(_CancellationLineView(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,orderLineId: freezed == orderLineId ? _self.orderLineId : orderLineId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
