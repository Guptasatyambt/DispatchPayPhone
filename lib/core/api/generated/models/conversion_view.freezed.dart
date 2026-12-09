// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversion_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConversionView {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get factor; String? get unit;
/// Create a copy of ConversionView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversionViewCopyWith<ConversionView> get copyWith => _$ConversionViewCopyWithImpl<ConversionView>(this as ConversionView, _$identity);

  /// Serializes this ConversionView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversionView&&(identical(other.factor, factor) || other.factor == factor)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,factor,unit);

@override
String toString() {
  return 'ConversionView(factor: $factor, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $ConversionViewCopyWith<$Res>  {
  factory $ConversionViewCopyWith(ConversionView value, $Res Function(ConversionView) _then) = _$ConversionViewCopyWithImpl;
@useResult
$Res call({
 String? factor, String? unit
});




}
/// @nodoc
class _$ConversionViewCopyWithImpl<$Res>
    implements $ConversionViewCopyWith<$Res> {
  _$ConversionViewCopyWithImpl(this._self, this._then);

  final ConversionView _self;
  final $Res Function(ConversionView) _then;

/// Create a copy of ConversionView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? factor = freezed,Object? unit = freezed,}) {
  return _then(_self.copyWith(
factor: freezed == factor ? _self.factor : factor // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConversionView].
extension ConversionViewPatterns on ConversionView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversionView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversionView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversionView value)  $default,){
final _that = this;
switch (_that) {
case _ConversionView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversionView value)?  $default,){
final _that = this;
switch (_that) {
case _ConversionView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? factor,  String? unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversionView() when $default != null:
return $default(_that.factor,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? factor,  String? unit)  $default,) {final _that = this;
switch (_that) {
case _ConversionView():
return $default(_that.factor,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? factor,  String? unit)?  $default,) {final _that = this;
switch (_that) {
case _ConversionView() when $default != null:
return $default(_that.factor,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConversionView implements ConversionView {
  const _ConversionView({this.factor, this.unit});
  factory _ConversionView.fromJson(Map<String, dynamic> json) => _$ConversionViewFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? factor;
@override final  String? unit;

/// Create a copy of ConversionView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversionViewCopyWith<_ConversionView> get copyWith => __$ConversionViewCopyWithImpl<_ConversionView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConversionViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversionView&&(identical(other.factor, factor) || other.factor == factor)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,factor,unit);

@override
String toString() {
  return 'ConversionView(factor: $factor, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$ConversionViewCopyWith<$Res> implements $ConversionViewCopyWith<$Res> {
  factory _$ConversionViewCopyWith(_ConversionView value, $Res Function(_ConversionView) _then) = __$ConversionViewCopyWithImpl;
@override @useResult
$Res call({
 String? factor, String? unit
});




}
/// @nodoc
class __$ConversionViewCopyWithImpl<$Res>
    implements _$ConversionViewCopyWith<$Res> {
  __$ConversionViewCopyWithImpl(this._self, this._then);

  final _ConversionView _self;
  final $Res Function(_ConversionView) _then;

/// Create a copy of ConversionView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? factor = freezed,Object? unit = freezed,}) {
  return _then(_ConversionView(
factor: freezed == factor ? _self.factor : factor // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
