// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_line_batch_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnLineBatchView {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get baseQuantity; String? get batchId; String? get batchNumber; String? get expiryDate;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get restockedQuantity;
/// Create a copy of ReturnLineBatchView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnLineBatchViewCopyWith<ReturnLineBatchView> get copyWith => _$ReturnLineBatchViewCopyWithImpl<ReturnLineBatchView>(this as ReturnLineBatchView, _$identity);

  /// Serializes this ReturnLineBatchView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnLineBatchView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.restockedQuantity, restockedQuantity) || other.restockedQuantity == restockedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,batchId,batchNumber,expiryDate,restockedQuantity);

@override
String toString() {
  return 'ReturnLineBatchView(baseQuantity: $baseQuantity, batchId: $batchId, batchNumber: $batchNumber, expiryDate: $expiryDate, restockedQuantity: $restockedQuantity)';
}


}

/// @nodoc
abstract mixin class $ReturnLineBatchViewCopyWith<$Res>  {
  factory $ReturnLineBatchViewCopyWith(ReturnLineBatchView value, $Res Function(ReturnLineBatchView) _then) = _$ReturnLineBatchViewCopyWithImpl;
@useResult
$Res call({
 String? baseQuantity, String? batchId, String? batchNumber, String? expiryDate, String? restockedQuantity
});




}
/// @nodoc
class _$ReturnLineBatchViewCopyWithImpl<$Res>
    implements $ReturnLineBatchViewCopyWith<$Res> {
  _$ReturnLineBatchViewCopyWithImpl(this._self, this._then);

  final ReturnLineBatchView _self;
  final $Res Function(ReturnLineBatchView) _then;

/// Create a copy of ReturnLineBatchView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseQuantity = freezed,Object? batchId = freezed,Object? batchNumber = freezed,Object? expiryDate = freezed,Object? restockedQuantity = freezed,}) {
  return _then(_self.copyWith(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,restockedQuantity: freezed == restockedQuantity ? _self.restockedQuantity : restockedQuantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnLineBatchView].
extension ReturnLineBatchViewPatterns on ReturnLineBatchView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnLineBatchView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnLineBatchView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnLineBatchView value)  $default,){
final _that = this;
switch (_that) {
case _ReturnLineBatchView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnLineBatchView value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnLineBatchView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? baseQuantity,  String? batchId,  String? batchNumber,  String? expiryDate,  String? restockedQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnLineBatchView() when $default != null:
return $default(_that.baseQuantity,_that.batchId,_that.batchNumber,_that.expiryDate,_that.restockedQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? baseQuantity,  String? batchId,  String? batchNumber,  String? expiryDate,  String? restockedQuantity)  $default,) {final _that = this;
switch (_that) {
case _ReturnLineBatchView():
return $default(_that.baseQuantity,_that.batchId,_that.batchNumber,_that.expiryDate,_that.restockedQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? baseQuantity,  String? batchId,  String? batchNumber,  String? expiryDate,  String? restockedQuantity)?  $default,) {final _that = this;
switch (_that) {
case _ReturnLineBatchView() when $default != null:
return $default(_that.baseQuantity,_that.batchId,_that.batchNumber,_that.expiryDate,_that.restockedQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnLineBatchView implements ReturnLineBatchView {
  const _ReturnLineBatchView({this.baseQuantity, this.batchId, this.batchNumber, this.expiryDate, this.restockedQuantity});
  factory _ReturnLineBatchView.fromJson(Map<String, dynamic> json) => _$ReturnLineBatchViewFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? baseQuantity;
@override final  String? batchId;
@override final  String? batchNumber;
@override final  String? expiryDate;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? restockedQuantity;

/// Create a copy of ReturnLineBatchView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnLineBatchViewCopyWith<_ReturnLineBatchView> get copyWith => __$ReturnLineBatchViewCopyWithImpl<_ReturnLineBatchView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnLineBatchViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnLineBatchView&&(identical(other.baseQuantity, baseQuantity) || other.baseQuantity == baseQuantity)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.restockedQuantity, restockedQuantity) || other.restockedQuantity == restockedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseQuantity,batchId,batchNumber,expiryDate,restockedQuantity);

@override
String toString() {
  return 'ReturnLineBatchView(baseQuantity: $baseQuantity, batchId: $batchId, batchNumber: $batchNumber, expiryDate: $expiryDate, restockedQuantity: $restockedQuantity)';
}


}

/// @nodoc
abstract mixin class _$ReturnLineBatchViewCopyWith<$Res> implements $ReturnLineBatchViewCopyWith<$Res> {
  factory _$ReturnLineBatchViewCopyWith(_ReturnLineBatchView value, $Res Function(_ReturnLineBatchView) _then) = __$ReturnLineBatchViewCopyWithImpl;
@override @useResult
$Res call({
 String? baseQuantity, String? batchId, String? batchNumber, String? expiryDate, String? restockedQuantity
});




}
/// @nodoc
class __$ReturnLineBatchViewCopyWithImpl<$Res>
    implements _$ReturnLineBatchViewCopyWith<$Res> {
  __$ReturnLineBatchViewCopyWithImpl(this._self, this._then);

  final _ReturnLineBatchView _self;
  final $Res Function(_ReturnLineBatchView) _then;

/// Create a copy of ReturnLineBatchView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseQuantity = freezed,Object? batchId = freezed,Object? batchNumber = freezed,Object? expiryDate = freezed,Object? restockedQuantity = freezed,}) {
  return _then(_ReturnLineBatchView(
baseQuantity: freezed == baseQuantity ? _self.baseQuantity : baseQuantity // ignore: cast_nullable_to_non_nullable
as String?,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,restockedQuantity: freezed == restockedQuantity ? _self.restockedQuantity : restockedQuantity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
