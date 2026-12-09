// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inspection_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InspectionLineRequest {

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get restockQuantity; String? get returnLineId;/// one of {@link WriteOffReason WriteOffReason}, for the quantity not restocked
 String? get writeOffReason;
/// Create a copy of InspectionLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InspectionLineRequestCopyWith<InspectionLineRequest> get copyWith => _$InspectionLineRequestCopyWithImpl<InspectionLineRequest>(this as InspectionLineRequest, _$identity);

  /// Serializes this InspectionLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InspectionLineRequest&&(identical(other.restockQuantity, restockQuantity) || other.restockQuantity == restockQuantity)&&(identical(other.returnLineId, returnLineId) || other.returnLineId == returnLineId)&&(identical(other.writeOffReason, writeOffReason) || other.writeOffReason == writeOffReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,restockQuantity,returnLineId,writeOffReason);

@override
String toString() {
  return 'InspectionLineRequest(restockQuantity: $restockQuantity, returnLineId: $returnLineId, writeOffReason: $writeOffReason)';
}


}

/// @nodoc
abstract mixin class $InspectionLineRequestCopyWith<$Res>  {
  factory $InspectionLineRequestCopyWith(InspectionLineRequest value, $Res Function(InspectionLineRequest) _then) = _$InspectionLineRequestCopyWithImpl;
@useResult
$Res call({
 String? restockQuantity, String? returnLineId, String? writeOffReason
});




}
/// @nodoc
class _$InspectionLineRequestCopyWithImpl<$Res>
    implements $InspectionLineRequestCopyWith<$Res> {
  _$InspectionLineRequestCopyWithImpl(this._self, this._then);

  final InspectionLineRequest _self;
  final $Res Function(InspectionLineRequest) _then;

/// Create a copy of InspectionLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? restockQuantity = freezed,Object? returnLineId = freezed,Object? writeOffReason = freezed,}) {
  return _then(_self.copyWith(
restockQuantity: freezed == restockQuantity ? _self.restockQuantity : restockQuantity // ignore: cast_nullable_to_non_nullable
as String?,returnLineId: freezed == returnLineId ? _self.returnLineId : returnLineId // ignore: cast_nullable_to_non_nullable
as String?,writeOffReason: freezed == writeOffReason ? _self.writeOffReason : writeOffReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InspectionLineRequest].
extension InspectionLineRequestPatterns on InspectionLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InspectionLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InspectionLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InspectionLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _InspectionLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InspectionLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _InspectionLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? restockQuantity,  String? returnLineId,  String? writeOffReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InspectionLineRequest() when $default != null:
return $default(_that.restockQuantity,_that.returnLineId,_that.writeOffReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? restockQuantity,  String? returnLineId,  String? writeOffReason)  $default,) {final _that = this;
switch (_that) {
case _InspectionLineRequest():
return $default(_that.restockQuantity,_that.returnLineId,_that.writeOffReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? restockQuantity,  String? returnLineId,  String? writeOffReason)?  $default,) {final _that = this;
switch (_that) {
case _InspectionLineRequest() when $default != null:
return $default(_that.restockQuantity,_that.returnLineId,_that.writeOffReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InspectionLineRequest implements InspectionLineRequest {
  const _InspectionLineRequest({this.restockQuantity, this.returnLineId, this.writeOffReason});
  factory _InspectionLineRequest.fromJson(Map<String, dynamic> json) => _$InspectionLineRequestFromJson(json);

/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? restockQuantity;
@override final  String? returnLineId;
/// one of {@link WriteOffReason WriteOffReason}, for the quantity not restocked
@override final  String? writeOffReason;

/// Create a copy of InspectionLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InspectionLineRequestCopyWith<_InspectionLineRequest> get copyWith => __$InspectionLineRequestCopyWithImpl<_InspectionLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InspectionLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InspectionLineRequest&&(identical(other.restockQuantity, restockQuantity) || other.restockQuantity == restockQuantity)&&(identical(other.returnLineId, returnLineId) || other.returnLineId == returnLineId)&&(identical(other.writeOffReason, writeOffReason) || other.writeOffReason == writeOffReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,restockQuantity,returnLineId,writeOffReason);

@override
String toString() {
  return 'InspectionLineRequest(restockQuantity: $restockQuantity, returnLineId: $returnLineId, writeOffReason: $writeOffReason)';
}


}

/// @nodoc
abstract mixin class _$InspectionLineRequestCopyWith<$Res> implements $InspectionLineRequestCopyWith<$Res> {
  factory _$InspectionLineRequestCopyWith(_InspectionLineRequest value, $Res Function(_InspectionLineRequest) _then) = __$InspectionLineRequestCopyWithImpl;
@override @useResult
$Res call({
 String? restockQuantity, String? returnLineId, String? writeOffReason
});




}
/// @nodoc
class __$InspectionLineRequestCopyWithImpl<$Res>
    implements _$InspectionLineRequestCopyWith<$Res> {
  __$InspectionLineRequestCopyWithImpl(this._self, this._then);

  final _InspectionLineRequest _self;
  final $Res Function(_InspectionLineRequest) _then;

/// Create a copy of InspectionLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? restockQuantity = freezed,Object? returnLineId = freezed,Object? writeOffReason = freezed,}) {
  return _then(_InspectionLineRequest(
restockQuantity: freezed == restockQuantity ? _self.restockQuantity : restockQuantity // ignore: cast_nullable_to_non_nullable
as String?,returnLineId: freezed == returnLineId ? _self.returnLineId : returnLineId // ignore: cast_nullable_to_non_nullable
as String?,writeOffReason: freezed == writeOffReason ? _self.writeOffReason : writeOffReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
