// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_warning.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockWarning {

 String? get code; int? get line; String? get message;
/// Create a copy of StockWarning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockWarningCopyWith<StockWarning> get copyWith => _$StockWarningCopyWithImpl<StockWarning>(this as StockWarning, _$identity);

  /// Serializes this StockWarning to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockWarning&&(identical(other.code, code) || other.code == code)&&(identical(other.line, line) || other.line == line)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,line,message);

@override
String toString() {
  return 'StockWarning(code: $code, line: $line, message: $message)';
}


}

/// @nodoc
abstract mixin class $StockWarningCopyWith<$Res>  {
  factory $StockWarningCopyWith(StockWarning value, $Res Function(StockWarning) _then) = _$StockWarningCopyWithImpl;
@useResult
$Res call({
 String? code, int? line, String? message
});




}
/// @nodoc
class _$StockWarningCopyWithImpl<$Res>
    implements $StockWarningCopyWith<$Res> {
  _$StockWarningCopyWithImpl(this._self, this._then);

  final StockWarning _self;
  final $Res Function(StockWarning) _then;

/// Create a copy of StockWarning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? line = freezed,Object? message = freezed,}) {
  return _then(_self.copyWith(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockWarning].
extension StockWarningPatterns on StockWarning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockWarning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockWarning() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockWarning value)  $default,){
final _that = this;
switch (_that) {
case _StockWarning():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockWarning value)?  $default,){
final _that = this;
switch (_that) {
case _StockWarning() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? code,  int? line,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockWarning() when $default != null:
return $default(_that.code,_that.line,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? code,  int? line,  String? message)  $default,) {final _that = this;
switch (_that) {
case _StockWarning():
return $default(_that.code,_that.line,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? code,  int? line,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _StockWarning() when $default != null:
return $default(_that.code,_that.line,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StockWarning implements StockWarning {
  const _StockWarning({this.code, this.line, this.message});
  factory _StockWarning.fromJson(Map<String, dynamic> json) => _$StockWarningFromJson(json);

@override final  String? code;
@override final  int? line;
@override final  String? message;

/// Create a copy of StockWarning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockWarningCopyWith<_StockWarning> get copyWith => __$StockWarningCopyWithImpl<_StockWarning>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StockWarningToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockWarning&&(identical(other.code, code) || other.code == code)&&(identical(other.line, line) || other.line == line)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,line,message);

@override
String toString() {
  return 'StockWarning(code: $code, line: $line, message: $message)';
}


}

/// @nodoc
abstract mixin class _$StockWarningCopyWith<$Res> implements $StockWarningCopyWith<$Res> {
  factory _$StockWarningCopyWith(_StockWarning value, $Res Function(_StockWarning) _then) = __$StockWarningCopyWithImpl;
@override @useResult
$Res call({
 String? code, int? line, String? message
});




}
/// @nodoc
class __$StockWarningCopyWithImpl<$Res>
    implements _$StockWarningCopyWith<$Res> {
  __$StockWarningCopyWithImpl(this._self, this._then);

  final _StockWarning _self;
  final $Res Function(_StockWarning) _then;

/// Create a copy of StockWarning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? line = freezed,Object? message = freezed,}) {
  return _then(_StockWarning(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
