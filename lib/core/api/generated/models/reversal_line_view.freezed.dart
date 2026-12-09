// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reversal_line_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReversalLineView {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get baseQuantity; String? get dispatchLineId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity; String? get unit;
/// Create a copy of ReversalLineView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReversalLineViewCopyWith<ReversalLineView> get copyWith => _$ReversalLineViewCopyWithImpl<ReversalLineView>(this as ReversalLineView, _$identity);

  /// Serializes this ReversalLineView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReversalLineView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.dispatchLineId, dispatchLineId) || other.dispatchLineId == dispatchLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,dispatchLineId,quantity,unit);

@override
String toString() {
  return 'ReversalLineView(baseQuantity: $baseQuantity, dispatchLineId: $dispatchLineId, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $ReversalLineViewCopyWith<$Res>  {
  factory $ReversalLineViewCopyWith(ReversalLineView value, $Res Function(ReversalLineView) _then) = _$ReversalLineViewCopyWithImpl;
@useResult
$Res call({
 String? baseQuantity, String? dispatchLineId, String? quantity, String? unit
});




}
/// @nodoc
class _$ReversalLineViewCopyWithImpl<$Res>
    implements $ReversalLineViewCopyWith<$Res> {
  _$ReversalLineViewCopyWithImpl(this._self, this._then);

  final ReversalLineView _self;
  final $Res Function(ReversalLineView) _then;

/// Create a copy of ReversalLineView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseQuantity = freezed,Object? dispatchLineId = freezed,Object? quantity = freezed,Object? unit = freezed,}) {
  return _then(_self.copyWith(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,dispatchLineId: freezed == dispatchLineId ? _self.dispatchLineId : dispatchLineId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReversalLineView].
extension ReversalLineViewPatterns on ReversalLineView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReversalLineView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReversalLineView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReversalLineView value)  $default,){
final _that = this;
switch (_that) {
case _ReversalLineView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReversalLineView value)?  $default,){
final _that = this;
switch (_that) {
case _ReversalLineView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? baseQuantity,  String? dispatchLineId,  String? quantity,  String? unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReversalLineView() when $default != null:
return $default(_that.baseQuantity,_that.dispatchLineId,_that.quantity,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? baseQuantity,  String? dispatchLineId,  String? quantity,  String? unit)  $default,) {final _that = this;
switch (_that) {
case _ReversalLineView():
return $default(_that.baseQuantity,_that.dispatchLineId,_that.quantity,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? baseQuantity,  String? dispatchLineId,  String? quantity,  String? unit)?  $default,) {final _that = this;
switch (_that) {
case _ReversalLineView() when $default != null:
return $default(_that.baseQuantity,_that.dispatchLineId,_that.quantity,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReversalLineView implements ReversalLineView {
  const _ReversalLineView({this.baseQuantity, this.dispatchLineId, this.quantity, this.unit});
  factory _ReversalLineView.fromJson(Map<String, dynamic> json) => _$ReversalLineViewFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? baseQuantity;
@override final  String? dispatchLineId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
@override final  String? unit;

/// Create a copy of ReversalLineView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReversalLineViewCopyWith<_ReversalLineView> get copyWith => __$ReversalLineViewCopyWithImpl<_ReversalLineView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReversalLineViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReversalLineView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.dispatchLineId, dispatchLineId) || other.dispatchLineId == dispatchLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,dispatchLineId,quantity,unit);

@override
String toString() {
  return 'ReversalLineView(baseQuantity: $baseQuantity, dispatchLineId: $dispatchLineId, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$ReversalLineViewCopyWith<$Res> implements $ReversalLineViewCopyWith<$Res> {
  factory _$ReversalLineViewCopyWith(_ReversalLineView value, $Res Function(_ReversalLineView) _then) = __$ReversalLineViewCopyWithImpl;
@override @useResult
$Res call({
 String? baseQuantity, String? dispatchLineId, String? quantity, String? unit
});




}
/// @nodoc
class __$ReversalLineViewCopyWithImpl<$Res>
    implements _$ReversalLineViewCopyWith<$Res> {
  __$ReversalLineViewCopyWithImpl(this._self, this._then);

  final _ReversalLineView _self;
  final $Res Function(_ReversalLineView) _then;

/// Create a copy of ReversalLineView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseQuantity = freezed,Object? dispatchLineId = freezed,Object? quantity = freezed,Object? unit = freezed,}) {
  return _then(_ReversalLineView(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,dispatchLineId: freezed == dispatchLineId ? _self.dispatchLineId : dispatchLineId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
