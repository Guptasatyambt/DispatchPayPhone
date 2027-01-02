// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'batch_cost.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BatchCost {

/// what one base unit of the batch cost in paise; <code>null</code> when not set
 int? get buyingPrice;
/// Create a copy of BatchCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchCostCopyWith<BatchCost> get copyWith => _$BatchCostCopyWithImpl<BatchCost>(this as BatchCost, _$identity);

  /// Serializes this BatchCost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchCost&&(identical(other.buyingPrice, buyingPrice) || other.buyingPrice == buyingPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,buyingPrice);

@override
String toString() {
  return 'BatchCost(buyingPrice: $buyingPrice)';
}


}

/// @nodoc
abstract mixin class $BatchCostCopyWith<$Res>  {
  factory $BatchCostCopyWith(BatchCost value, $Res Function(BatchCost) _then) = _$BatchCostCopyWithImpl;
@useResult
$Res call({
 int? buyingPrice
});




}
/// @nodoc
class _$BatchCostCopyWithImpl<$Res>
    implements $BatchCostCopyWith<$Res> {
  _$BatchCostCopyWithImpl(this._self, this._then);

  final BatchCost _self;
  final $Res Function(BatchCost) _then;

/// Create a copy of BatchCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? buyingPrice = freezed,}) {
  return _then(_self.copyWith(
buyingPrice: freezed == buyingPrice ? _self.buyingPrice : buyingPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchCost].
extension BatchCostPatterns on BatchCost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchCost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchCost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchCost value)  $default,){
final _that = this;
switch (_that) {
case _BatchCost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchCost value)?  $default,){
final _that = this;
switch (_that) {
case _BatchCost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? buyingPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchCost() when $default != null:
return $default(_that.buyingPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? buyingPrice)  $default,) {final _that = this;
switch (_that) {
case _BatchCost():
return $default(_that.buyingPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? buyingPrice)?  $default,) {final _that = this;
switch (_that) {
case _BatchCost() when $default != null:
return $default(_that.buyingPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatchCost implements BatchCost {
  const _BatchCost({this.buyingPrice});
  factory _BatchCost.fromJson(Map<String, dynamic> json) => _$BatchCostFromJson(json);

/// what one base unit of the batch cost in paise; <code>null</code> when not set
@override final  int? buyingPrice;

/// Create a copy of BatchCost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchCostCopyWith<_BatchCost> get copyWith => __$BatchCostCopyWithImpl<_BatchCost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatchCostToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchCost&&(identical(other.buyingPrice, buyingPrice) || other.buyingPrice == buyingPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,buyingPrice);

@override
String toString() {
  return 'BatchCost(buyingPrice: $buyingPrice)';
}


}

/// @nodoc
abstract mixin class _$BatchCostCopyWith<$Res> implements $BatchCostCopyWith<$Res> {
  factory _$BatchCostCopyWith(_BatchCost value, $Res Function(_BatchCost) _then) = __$BatchCostCopyWithImpl;
@override @useResult
$Res call({
 int? buyingPrice
});




}
/// @nodoc
class __$BatchCostCopyWithImpl<$Res>
    implements _$BatchCostCopyWith<$Res> {
  __$BatchCostCopyWithImpl(this._self, this._then);

  final _BatchCost _self;
  final $Res Function(_BatchCost) _then;

/// Create a copy of BatchCost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? buyingPrice = freezed,}) {
  return _then(_BatchCost(
buyingPrice: freezed == buyingPrice ? _self.buyingPrice : buyingPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
