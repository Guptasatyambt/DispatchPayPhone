// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'replace_conversions_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReplaceConversionsRequest {

 List<ConversionRequest> get conversions; int get version;
/// Create a copy of ReplaceConversionsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReplaceConversionsRequestCopyWith<ReplaceConversionsRequest> get copyWith => _$ReplaceConversionsRequestCopyWithImpl<ReplaceConversionsRequest>(this as ReplaceConversionsRequest, _$identity);

  /// Serializes this ReplaceConversionsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReplaceConversionsRequest&&const DeepCollectionEquality().equals(other.conversions, conversions)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(conversions),version);

@override
String toString() {
  return 'ReplaceConversionsRequest(conversions: $conversions, version: $version)';
}


}

/// @nodoc
abstract mixin class $ReplaceConversionsRequestCopyWith<$Res>  {
  factory $ReplaceConversionsRequestCopyWith(ReplaceConversionsRequest value, $Res Function(ReplaceConversionsRequest) _then) = _$ReplaceConversionsRequestCopyWithImpl;
@useResult
$Res call({
 List<ConversionRequest> conversions, int version
});




}
/// @nodoc
class _$ReplaceConversionsRequestCopyWithImpl<$Res>
    implements $ReplaceConversionsRequestCopyWith<$Res> {
  _$ReplaceConversionsRequestCopyWithImpl(this._self, this._then);

  final ReplaceConversionsRequest _self;
  final $Res Function(ReplaceConversionsRequest) _then;

/// Create a copy of ReplaceConversionsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conversions = null,Object? version = null,}) {
  return _then(_self.copyWith(
conversions: null == conversions ? _self.conversions : conversions // ignore: cast_nullable_to_non_nullable
as List<ConversionRequest>,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReplaceConversionsRequest].
extension ReplaceConversionsRequestPatterns on ReplaceConversionsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReplaceConversionsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReplaceConversionsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReplaceConversionsRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReplaceConversionsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReplaceConversionsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReplaceConversionsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ConversionRequest> conversions,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReplaceConversionsRequest() when $default != null:
return $default(_that.conversions,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ConversionRequest> conversions,  int version)  $default,) {final _that = this;
switch (_that) {
case _ReplaceConversionsRequest():
return $default(_that.conversions,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ConversionRequest> conversions,  int version)?  $default,) {final _that = this;
switch (_that) {
case _ReplaceConversionsRequest() when $default != null:
return $default(_that.conversions,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReplaceConversionsRequest implements ReplaceConversionsRequest {
  const _ReplaceConversionsRequest({required final  List<ConversionRequest> conversions, required this.version}): _conversions = conversions;
  factory _ReplaceConversionsRequest.fromJson(Map<String, dynamic> json) => _$ReplaceConversionsRequestFromJson(json);

 final  List<ConversionRequest> _conversions;
@override List<ConversionRequest> get conversions {
  if (_conversions is EqualUnmodifiableListView) return _conversions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conversions);
}

@override final  int version;

/// Create a copy of ReplaceConversionsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReplaceConversionsRequestCopyWith<_ReplaceConversionsRequest> get copyWith => __$ReplaceConversionsRequestCopyWithImpl<_ReplaceConversionsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReplaceConversionsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReplaceConversionsRequest&&const DeepCollectionEquality().equals(other._conversions, _conversions)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_conversions),version);

@override
String toString() {
  return 'ReplaceConversionsRequest(conversions: $conversions, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ReplaceConversionsRequestCopyWith<$Res> implements $ReplaceConversionsRequestCopyWith<$Res> {
  factory _$ReplaceConversionsRequestCopyWith(_ReplaceConversionsRequest value, $Res Function(_ReplaceConversionsRequest) _then) = __$ReplaceConversionsRequestCopyWithImpl;
@override @useResult
$Res call({
 List<ConversionRequest> conversions, int version
});




}
/// @nodoc
class __$ReplaceConversionsRequestCopyWithImpl<$Res>
    implements _$ReplaceConversionsRequestCopyWith<$Res> {
  __$ReplaceConversionsRequestCopyWithImpl(this._self, this._then);

  final _ReplaceConversionsRequest _self;
  final $Res Function(_ReplaceConversionsRequest) _then;

/// Create a copy of ReplaceConversionsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? conversions = null,Object? version = null,}) {
  return _then(_ReplaceConversionsRequest(
conversions: null == conversions ? _self._conversions : conversions // ignore: cast_nullable_to_non_nullable
as List<ConversionRequest>,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
