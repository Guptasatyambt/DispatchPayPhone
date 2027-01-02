// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_create_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExportCreateRequest {

 String? get asOf;/// <code>SUMMARY</code>, <code>AGING</code>, <code>UNMATCHED</code> or <code>NEAR_EXPIRY</code> (the business's.
///                near-expiry window, over the requester's godowns).
 String? get report;
/// Create a copy of ExportCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportCreateRequestCopyWith<ExportCreateRequest> get copyWith => _$ExportCreateRequestCopyWithImpl<ExportCreateRequest>(this as ExportCreateRequest, _$identity);

  /// Serializes this ExportCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportCreateRequest&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.report, report) || other.report == report));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,report);

@override
String toString() {
  return 'ExportCreateRequest(asOf: $asOf, report: $report)';
}


}

/// @nodoc
abstract mixin class $ExportCreateRequestCopyWith<$Res>  {
  factory $ExportCreateRequestCopyWith(ExportCreateRequest value, $Res Function(ExportCreateRequest) _then) = _$ExportCreateRequestCopyWithImpl;
@useResult
$Res call({
 String? asOf, String? report
});




}
/// @nodoc
class _$ExportCreateRequestCopyWithImpl<$Res>
    implements $ExportCreateRequestCopyWith<$Res> {
  _$ExportCreateRequestCopyWithImpl(this._self, this._then);

  final ExportCreateRequest _self;
  final $Res Function(ExportCreateRequest) _then;

/// Create a copy of ExportCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asOf = freezed,Object? report = freezed,}) {
  return _then(_self.copyWith(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExportCreateRequest].
extension ExportCreateRequestPatterns on ExportCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExportCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExportCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExportCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _ExportCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExportCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ExportCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? asOf,  String? report)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExportCreateRequest() when $default != null:
return $default(_that.asOf,_that.report);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? asOf,  String? report)  $default,) {final _that = this;
switch (_that) {
case _ExportCreateRequest():
return $default(_that.asOf,_that.report);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? asOf,  String? report)?  $default,) {final _that = this;
switch (_that) {
case _ExportCreateRequest() when $default != null:
return $default(_that.asOf,_that.report);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExportCreateRequest implements ExportCreateRequest {
  const _ExportCreateRequest({this.asOf, this.report});
  factory _ExportCreateRequest.fromJson(Map<String, dynamic> json) => _$ExportCreateRequestFromJson(json);

@override final  String? asOf;
/// <code>SUMMARY</code>, <code>AGING</code>, <code>UNMATCHED</code> or <code>NEAR_EXPIRY</code> (the business's.
///                near-expiry window, over the requester's godowns).
@override final  String? report;

/// Create a copy of ExportCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExportCreateRequestCopyWith<_ExportCreateRequest> get copyWith => __$ExportCreateRequestCopyWithImpl<_ExportCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExportCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExportCreateRequest&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.report, report) || other.report == report));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,report);

@override
String toString() {
  return 'ExportCreateRequest(asOf: $asOf, report: $report)';
}


}

/// @nodoc
abstract mixin class _$ExportCreateRequestCopyWith<$Res> implements $ExportCreateRequestCopyWith<$Res> {
  factory _$ExportCreateRequestCopyWith(_ExportCreateRequest value, $Res Function(_ExportCreateRequest) _then) = __$ExportCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 String? asOf, String? report
});




}
/// @nodoc
class __$ExportCreateRequestCopyWithImpl<$Res>
    implements _$ExportCreateRequestCopyWith<$Res> {
  __$ExportCreateRequestCopyWithImpl(this._self, this._then);

  final _ExportCreateRequest _self;
  final $Res Function(_ExportCreateRequest) _then;

/// Create a copy of ExportCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asOf = freezed,Object? report = freezed,}) {
  return _then(_ExportCreateRequest(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
