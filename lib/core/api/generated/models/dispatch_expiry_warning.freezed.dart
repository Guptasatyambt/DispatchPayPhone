// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_expiry_warning.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchExpiryWarning {

 String? get batchId; String? get batchNumber; String? get code;/// negative once expired
 int? get daysToExpiry; String? get expiryDate;/// the dispatch line number
 int? get line; String? get message;
/// Create a copy of DispatchExpiryWarning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchExpiryWarningCopyWith<DispatchExpiryWarning> get copyWith => _$DispatchExpiryWarningCopyWithImpl<DispatchExpiryWarning>(this as DispatchExpiryWarning, _$identity);

  /// Serializes this DispatchExpiryWarning to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchExpiryWarning&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.code, code) || other.code == code)&&(identical(other.daysToExpiry, daysToExpiry) || other.daysToExpiry == daysToExpiry)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.line, line) || other.line == line)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,batchId,batchNumber,code,daysToExpiry,expiryDate,line,message);

@override
String toString() {
  return 'DispatchExpiryWarning(batchId: $batchId, batchNumber: $batchNumber, code: $code, daysToExpiry: $daysToExpiry, expiryDate: $expiryDate, line: $line, message: $message)';
}


}

/// @nodoc
abstract mixin class $DispatchExpiryWarningCopyWith<$Res>  {
  factory $DispatchExpiryWarningCopyWith(DispatchExpiryWarning value, $Res Function(DispatchExpiryWarning) _then) = _$DispatchExpiryWarningCopyWithImpl;
@useResult
$Res call({
 String? batchId, String? batchNumber, String? code, int? daysToExpiry, String? expiryDate, int? line, String? message
});




}
/// @nodoc
class _$DispatchExpiryWarningCopyWithImpl<$Res>
    implements $DispatchExpiryWarningCopyWith<$Res> {
  _$DispatchExpiryWarningCopyWithImpl(this._self, this._then);

  final DispatchExpiryWarning _self;
  final $Res Function(DispatchExpiryWarning) _then;

/// Create a copy of DispatchExpiryWarning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? batchId = freezed,Object? batchNumber = freezed,Object? code = freezed,Object? daysToExpiry = freezed,Object? expiryDate = freezed,Object? line = freezed,Object? message = freezed,}) {
  return _then(_self.copyWith(
batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,daysToExpiry: freezed == daysToExpiry ? _self.daysToExpiry : daysToExpiry // ignore: cast_nullable_to_non_nullable
as int?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DispatchExpiryWarning].
extension DispatchExpiryWarningPatterns on DispatchExpiryWarning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchExpiryWarning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchExpiryWarning() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchExpiryWarning value)  $default,){
final _that = this;
switch (_that) {
case _DispatchExpiryWarning():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchExpiryWarning value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchExpiryWarning() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? batchId,  String? batchNumber,  String? code,  int? daysToExpiry,  String? expiryDate,  int? line,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchExpiryWarning() when $default != null:
return $default(_that.batchId,_that.batchNumber,_that.code,_that.daysToExpiry,_that.expiryDate,_that.line,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? batchId,  String? batchNumber,  String? code,  int? daysToExpiry,  String? expiryDate,  int? line,  String? message)  $default,) {final _that = this;
switch (_that) {
case _DispatchExpiryWarning():
return $default(_that.batchId,_that.batchNumber,_that.code,_that.daysToExpiry,_that.expiryDate,_that.line,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? batchId,  String? batchNumber,  String? code,  int? daysToExpiry,  String? expiryDate,  int? line,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _DispatchExpiryWarning() when $default != null:
return $default(_that.batchId,_that.batchNumber,_that.code,_that.daysToExpiry,_that.expiryDate,_that.line,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchExpiryWarning implements DispatchExpiryWarning {
  const _DispatchExpiryWarning({this.batchId, this.batchNumber, this.code, this.daysToExpiry, this.expiryDate, this.line, this.message});
  factory _DispatchExpiryWarning.fromJson(Map<String, dynamic> json) => _$DispatchExpiryWarningFromJson(json);

@override final  String? batchId;
@override final  String? batchNumber;
@override final  String? code;
/// negative once expired
@override final  int? daysToExpiry;
@override final  String? expiryDate;
/// the dispatch line number
@override final  int? line;
@override final  String? message;

/// Create a copy of DispatchExpiryWarning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchExpiryWarningCopyWith<_DispatchExpiryWarning> get copyWith => __$DispatchExpiryWarningCopyWithImpl<_DispatchExpiryWarning>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchExpiryWarningToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchExpiryWarning&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.code, code) || other.code == code)&&(identical(other.daysToExpiry, daysToExpiry) || other.daysToExpiry == daysToExpiry)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.line, line) || other.line == line)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,batchId,batchNumber,code,daysToExpiry,expiryDate,line,message);

@override
String toString() {
  return 'DispatchExpiryWarning(batchId: $batchId, batchNumber: $batchNumber, code: $code, daysToExpiry: $daysToExpiry, expiryDate: $expiryDate, line: $line, message: $message)';
}


}

/// @nodoc
abstract mixin class _$DispatchExpiryWarningCopyWith<$Res> implements $DispatchExpiryWarningCopyWith<$Res> {
  factory _$DispatchExpiryWarningCopyWith(_DispatchExpiryWarning value, $Res Function(_DispatchExpiryWarning) _then) = __$DispatchExpiryWarningCopyWithImpl;
@override @useResult
$Res call({
 String? batchId, String? batchNumber, String? code, int? daysToExpiry, String? expiryDate, int? line, String? message
});




}
/// @nodoc
class __$DispatchExpiryWarningCopyWithImpl<$Res>
    implements _$DispatchExpiryWarningCopyWith<$Res> {
  __$DispatchExpiryWarningCopyWithImpl(this._self, this._then);

  final _DispatchExpiryWarning _self;
  final $Res Function(_DispatchExpiryWarning) _then;

/// Create a copy of DispatchExpiryWarning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? batchId = freezed,Object? batchNumber = freezed,Object? code = freezed,Object? daysToExpiry = freezed,Object? expiryDate = freezed,Object? line = freezed,Object? message = freezed,}) {
  return _then(_DispatchExpiryWarning(
batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,batchNumber: freezed == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,daysToExpiry: freezed == daysToExpiry ? _self.daysToExpiry : daysToExpiry // ignore: cast_nullable_to_non_nullable
as int?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
