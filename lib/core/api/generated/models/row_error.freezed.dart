// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'row_error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RowError {

 String? get code; String? get column; String? get message;
/// Create a copy of RowError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RowErrorCopyWith<RowError> get copyWith => _$RowErrorCopyWithImpl<RowError>(this as RowError, _$identity);

  /// Serializes this RowError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RowError&&(identical(other.code, code) || other.code == code)&&(identical(other.column, column) || other.column == column)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,column,message);

@override
String toString() {
  return 'RowError(code: $code, column: $column, message: $message)';
}


}

/// @nodoc
abstract mixin class $RowErrorCopyWith<$Res>  {
  factory $RowErrorCopyWith(RowError value, $Res Function(RowError) _then) = _$RowErrorCopyWithImpl;
@useResult
$Res call({
 String? code, String? column, String? message
});




}
/// @nodoc
class _$RowErrorCopyWithImpl<$Res>
    implements $RowErrorCopyWith<$Res> {
  _$RowErrorCopyWithImpl(this._self, this._then);

  final RowError _self;
  final $Res Function(RowError) _then;

/// Create a copy of RowError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? column = freezed,Object? message = freezed,}) {
  return _then(_self.copyWith(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,column: freezed == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RowError].
extension RowErrorPatterns on RowError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RowError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RowError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RowError value)  $default,){
final _that = this;
switch (_that) {
case _RowError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RowError value)?  $default,){
final _that = this;
switch (_that) {
case _RowError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? code,  String? column,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RowError() when $default != null:
return $default(_that.code,_that.column,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? code,  String? column,  String? message)  $default,) {final _that = this;
switch (_that) {
case _RowError():
return $default(_that.code,_that.column,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? code,  String? column,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _RowError() when $default != null:
return $default(_that.code,_that.column,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RowError implements RowError {
  const _RowError({this.code, this.column, this.message});
  factory _RowError.fromJson(Map<String, dynamic> json) => _$RowErrorFromJson(json);

@override final  String? code;
@override final  String? column;
@override final  String? message;

/// Create a copy of RowError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RowErrorCopyWith<_RowError> get copyWith => __$RowErrorCopyWithImpl<_RowError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RowErrorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RowError&&(identical(other.code, code) || other.code == code)&&(identical(other.column, column) || other.column == column)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,column,message);

@override
String toString() {
  return 'RowError(code: $code, column: $column, message: $message)';
}


}

/// @nodoc
abstract mixin class _$RowErrorCopyWith<$Res> implements $RowErrorCopyWith<$Res> {
  factory _$RowErrorCopyWith(_RowError value, $Res Function(_RowError) _then) = __$RowErrorCopyWithImpl;
@override @useResult
$Res call({
 String? code, String? column, String? message
});




}
/// @nodoc
class __$RowErrorCopyWithImpl<$Res>
    implements _$RowErrorCopyWith<$Res> {
  __$RowErrorCopyWithImpl(this._self, this._then);

  final _RowError _self;
  final $Res Function(_RowError) _then;

/// Create a copy of RowError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? column = freezed,Object? message = freezed,}) {
  return _then(_RowError(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,column: freezed == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
