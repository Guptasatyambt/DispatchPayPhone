// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'batch_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BatchRef {

 String? get batchNumber; String? get expiryDate; String? get id; String? get manufactureDate;
/// Create a copy of BatchRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchRefCopyWith<BatchRef> get copyWith => _$BatchRefCopyWithImpl<BatchRef>(this as BatchRef, _$identity);

  /// Serializes this BatchRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchRef&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.id, id) || other.id == id)&&(identical(other.manufactureDate, manufactureDate) || other.manufactureDate == manufactureDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,batchNumber,expiryDate,id,manufactureDate);

@override
String toString() {
  return 'BatchRef(batchNumber: $batchNumber, expiryDate: $expiryDate, id: $id, manufactureDate: $manufactureDate)';
}


}

/// @nodoc
abstract mixin class $BatchRefCopyWith<$Res>  {
  factory $BatchRefCopyWith(BatchRef value, $Res Function(BatchRef) _then) = _$BatchRefCopyWithImpl;
@useResult
$Res call({
 String? batchNumber, String? expiryDate, String? id, String? manufactureDate
});




}
/// @nodoc
class _$BatchRefCopyWithImpl<$Res>
    implements $BatchRefCopyWith<$Res> {
  _$BatchRefCopyWithImpl(this._self, this._then);

  final BatchRef _self;
  final $Res Function(BatchRef) _then;

/// Create a copy of BatchRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? batchNumber = freezed,Object? expiryDate = freezed,Object? id = freezed,Object? manufactureDate = freezed,}) {
  return _then(_self.copyWith(
batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,manufactureDate: freezed == manufactureDate ? _self.manufactureDate : manufactureDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchRef].
extension BatchRefPatterns on BatchRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchRef value)  $default,){
final _that = this;
switch (_that) {
case _BatchRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchRef value)?  $default,){
final _that = this;
switch (_that) {
case _BatchRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? batchNumber,  String? expiryDate,  String? id,  String? manufactureDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchRef() when $default != null:
return $default(_that.batchNumber,_that.expiryDate,_that.id,_that.manufactureDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? batchNumber,  String? expiryDate,  String? id,  String? manufactureDate)  $default,) {final _that = this;
switch (_that) {
case _BatchRef():
return $default(_that.batchNumber,_that.expiryDate,_that.id,_that.manufactureDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? batchNumber,  String? expiryDate,  String? id,  String? manufactureDate)?  $default,) {final _that = this;
switch (_that) {
case _BatchRef() when $default != null:
return $default(_that.batchNumber,_that.expiryDate,_that.id,_that.manufactureDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatchRef implements BatchRef {
  const _BatchRef({this.batchNumber, this.expiryDate, this.id, this.manufactureDate});
  factory _BatchRef.fromJson(Map<String, dynamic> json) => _$BatchRefFromJson(json);

@override final  String? batchNumber;
@override final  String? expiryDate;
@override final  String? id;
@override final  String? manufactureDate;

/// Create a copy of BatchRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchRefCopyWith<_BatchRef> get copyWith => __$BatchRefCopyWithImpl<_BatchRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatchRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchRef&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.id, id) || other.id == id)&&(identical(other.manufactureDate, manufactureDate) || other.manufactureDate == manufactureDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,batchNumber,expiryDate,id,manufactureDate);

@override
String toString() {
  return 'BatchRef(batchNumber: $batchNumber, expiryDate: $expiryDate, id: $id, manufactureDate: $manufactureDate)';
}


}

/// @nodoc
abstract mixin class _$BatchRefCopyWith<$Res> implements $BatchRefCopyWith<$Res> {
  factory _$BatchRefCopyWith(_BatchRef value, $Res Function(_BatchRef) _then) = __$BatchRefCopyWithImpl;
@override @useResult
$Res call({
 String? batchNumber, String? expiryDate, String? id, String? manufactureDate
});




}
/// @nodoc
class __$BatchRefCopyWithImpl<$Res>
    implements _$BatchRefCopyWith<$Res> {
  __$BatchRefCopyWithImpl(this._self, this._then);

  final _BatchRef _self;
  final $Res Function(_BatchRef) _then;

/// Create a copy of BatchRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? batchNumber = freezed,Object? expiryDate = freezed,Object? id = freezed,Object? manufactureDate = freezed,}) {
  return _then(_BatchRef(
batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,manufactureDate: freezed == manufactureDate ? _self.manufactureDate : manufactureDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
