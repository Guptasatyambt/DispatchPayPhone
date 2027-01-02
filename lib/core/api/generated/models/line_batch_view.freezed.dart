// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'line_batch_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LineBatchView {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get baseQuantity; String? get batchId; String? get batchNumber; String? get expiryDate;/// chosen on the draft, rather than by confirmation
 bool? get picked;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get returnedQuantity;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get reversedQuantity;
/// Create a copy of LineBatchView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LineBatchViewCopyWith<LineBatchView> get copyWith => _$LineBatchViewCopyWithImpl<LineBatchView>(this as LineBatchView, _$identity);

  /// Serializes this LineBatchView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LineBatchView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.picked, picked) || other.picked == picked)&&(identical(other.returnedQuantity, returnedQuantity) || other.returnedQuantity == returnedQuantity)&&(identical(other.reversedQuantity, reversedQuantity) || other.reversedQuantity == reversedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,batchId,batchNumber,expiryDate,picked,returnedQuantity,reversedQuantity);

@override
String toString() {
  return 'LineBatchView(baseQuantity: $baseQuantity, batchId: $batchId, batchNumber: $batchNumber, expiryDate: $expiryDate, picked: $picked, returnedQuantity: $returnedQuantity, reversedQuantity: $reversedQuantity)';
}


}

/// @nodoc
abstract mixin class $LineBatchViewCopyWith<$Res>  {
  factory $LineBatchViewCopyWith(LineBatchView value, $Res Function(LineBatchView) _then) = _$LineBatchViewCopyWithImpl;
@useResult
$Res call({
 String? baseQuantity, String? batchId, String? batchNumber, String? expiryDate, bool? picked, String? returnedQuantity, String? reversedQuantity
});




}
/// @nodoc
class _$LineBatchViewCopyWithImpl<$Res>
    implements $LineBatchViewCopyWith<$Res> {
  _$LineBatchViewCopyWithImpl(this._self, this._then);

  final LineBatchView _self;
  final $Res Function(LineBatchView) _then;

/// Create a copy of LineBatchView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseQuantity = freezed,Object? batchId = freezed,Object? batchNumber = freezed,Object? expiryDate = freezed,Object? picked = freezed,Object? returnedQuantity = freezed,Object? reversedQuantity = freezed,}) {
  return _then(_self.copyWith(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,picked: freezed == picked ? _self.picked : picked // ignore: cast_nullable_to_non_nullable
as bool?,returnedQuantity: freezed == returnedQuantity ? _self.returnedQuantity : returnedQuantity // ignore: cast_nullable_to_non_nullable
as String?,reversedQuantity: freezed == reversedQuantity ? _self.reversedQuantity : reversedQuantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LineBatchView].
extension LineBatchViewPatterns on LineBatchView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LineBatchView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LineBatchView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LineBatchView value)  $default,){
final _that = this;
switch (_that) {
case _LineBatchView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LineBatchView value)?  $default,){
final _that = this;
switch (_that) {
case _LineBatchView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? baseQuantity,  String? batchId,  String? batchNumber,  String? expiryDate,  bool? picked,  String? returnedQuantity,  String? reversedQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LineBatchView() when $default != null:
return $default(_that.baseQuantity,_that.batchId,_that.batchNumber,_that.expiryDate,_that.picked,_that.returnedQuantity,_that.reversedQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? baseQuantity,  String? batchId,  String? batchNumber,  String? expiryDate,  bool? picked,  String? returnedQuantity,  String? reversedQuantity)  $default,) {final _that = this;
switch (_that) {
case _LineBatchView():
return $default(_that.baseQuantity,_that.batchId,_that.batchNumber,_that.expiryDate,_that.picked,_that.returnedQuantity,_that.reversedQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? baseQuantity,  String? batchId,  String? batchNumber,  String? expiryDate,  bool? picked,  String? returnedQuantity,  String? reversedQuantity)?  $default,) {final _that = this;
switch (_that) {
case _LineBatchView() when $default != null:
return $default(_that.baseQuantity,_that.batchId,_that.batchNumber,_that.expiryDate,_that.picked,_that.returnedQuantity,_that.reversedQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LineBatchView implements LineBatchView {
  const _LineBatchView({this.baseQuantity, this.batchId, this.batchNumber, this.expiryDate, this.picked, this.returnedQuantity, this.reversedQuantity});
  factory _LineBatchView.fromJson(Map<String, dynamic> json) => _$LineBatchViewFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? baseQuantity;
@override final  String? batchId;
@override final  String? batchNumber;
@override final  String? expiryDate;
/// chosen on the draft, rather than by confirmation
@override final  bool? picked;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? returnedQuantity;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? reversedQuantity;

/// Create a copy of LineBatchView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LineBatchViewCopyWith<_LineBatchView> get copyWith => __$LineBatchViewCopyWithImpl<_LineBatchView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LineBatchViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LineBatchView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.picked, picked) || other.picked == picked)&&(identical(other.returnedQuantity, returnedQuantity) || other.returnedQuantity == returnedQuantity)&&(identical(other.reversedQuantity, reversedQuantity) || other.reversedQuantity == reversedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,batchId,batchNumber,expiryDate,picked,returnedQuantity,reversedQuantity);

@override
String toString() {
  return 'LineBatchView(baseQuantity: $baseQuantity, batchId: $batchId, batchNumber: $batchNumber, expiryDate: $expiryDate, picked: $picked, returnedQuantity: $returnedQuantity, reversedQuantity: $reversedQuantity)';
}


}

/// @nodoc
abstract mixin class _$LineBatchViewCopyWith<$Res> implements $LineBatchViewCopyWith<$Res> {
  factory _$LineBatchViewCopyWith(_LineBatchView value, $Res Function(_LineBatchView) _then) = __$LineBatchViewCopyWithImpl;
@override @useResult
$Res call({
 String? baseQuantity, String? batchId, String? batchNumber, String? expiryDate, bool? picked, String? returnedQuantity, String? reversedQuantity
});




}
/// @nodoc
class __$LineBatchViewCopyWithImpl<$Res>
    implements _$LineBatchViewCopyWith<$Res> {
  __$LineBatchViewCopyWithImpl(this._self, this._then);

  final _LineBatchView _self;
  final $Res Function(_LineBatchView) _then;

/// Create a copy of LineBatchView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseQuantity = freezed,Object? batchId = freezed,Object? batchNumber = freezed,Object? expiryDate = freezed,Object? picked = freezed,Object? returnedQuantity = freezed,Object? reversedQuantity = freezed,}) {
  return _then(_LineBatchView(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,picked: freezed == picked ? _self.picked : picked // ignore: cast_nullable_to_non_nullable
as bool?,returnedQuantity: freezed == returnedQuantity ? _self.returnedQuantity : returnedQuantity // ignore: cast_nullable_to_non_nullable
as String?,reversedQuantity: freezed == reversedQuantity ? _self.reversedQuantity : reversedQuantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
