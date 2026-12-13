// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'allocate_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AllocateRequest {

/// the business date, like 2026-12-01; today when omitted
 String? get allocatedOn;/// each invoice once, with the paise applied to it
 List<AllocationRequest>? get allocations; String? get note;
/// Create a copy of AllocateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllocateRequestCopyWith<AllocateRequest> get copyWith => _$AllocateRequestCopyWithImpl<AllocateRequest>(this as AllocateRequest, _$identity);

  /// Serializes this AllocateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllocateRequest&&(identical(other.allocatedOn, allocatedOn) || other.allocatedOn == allocatedOn)&&const DeepCollectionEquality().equals(other.allocations, allocations)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedOn,const DeepCollectionEquality().hash(allocations),note);

@override
String toString() {
  return 'AllocateRequest(allocatedOn: $allocatedOn, allocations: $allocations, note: $note)';
}


}

/// @nodoc
abstract mixin class $AllocateRequestCopyWith<$Res>  {
  factory $AllocateRequestCopyWith(AllocateRequest value, $Res Function(AllocateRequest) _then) = _$AllocateRequestCopyWithImpl;
@useResult
$Res call({
 String? allocatedOn, List<AllocationRequest>? allocations, String? note
});




}
/// @nodoc
class _$AllocateRequestCopyWithImpl<$Res>
    implements $AllocateRequestCopyWith<$Res> {
  _$AllocateRequestCopyWithImpl(this._self, this._then);

  final AllocateRequest _self;
  final $Res Function(AllocateRequest) _then;

/// Create a copy of AllocateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocatedOn = freezed,Object? allocations = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
allocatedOn: freezed == allocatedOn ? _self.allocatedOn : allocatedOn // ignore: cast_nullable_to_non_nullable
as String?,allocations: freezed == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AllocateRequest].
extension AllocateRequestPatterns on AllocateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllocateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllocateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllocateRequest value)  $default,){
final _that = this;
switch (_that) {
case _AllocateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllocateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AllocateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? allocatedOn,  List<AllocationRequest>? allocations,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllocateRequest() when $default != null:
return $default(_that.allocatedOn,_that.allocations,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? allocatedOn,  List<AllocationRequest>? allocations,  String? note)  $default,) {final _that = this;
switch (_that) {
case _AllocateRequest():
return $default(_that.allocatedOn,_that.allocations,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? allocatedOn,  List<AllocationRequest>? allocations,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _AllocateRequest() when $default != null:
return $default(_that.allocatedOn,_that.allocations,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllocateRequest implements AllocateRequest {
  const _AllocateRequest({this.allocatedOn, final  List<AllocationRequest>? allocations, this.note}): _allocations = allocations;
  factory _AllocateRequest.fromJson(Map<String, dynamic> json) => _$AllocateRequestFromJson(json);

/// the business date, like 2026-12-01; today when omitted
@override final  String? allocatedOn;
/// each invoice once, with the paise applied to it
 final  List<AllocationRequest>? _allocations;
/// each invoice once, with the paise applied to it
@override List<AllocationRequest>? get allocations {
  final value = _allocations;
  if (value == null) return null;
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;

/// Create a copy of AllocateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllocateRequestCopyWith<_AllocateRequest> get copyWith => __$AllocateRequestCopyWithImpl<_AllocateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllocateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllocateRequest&&(identical(other.allocatedOn, allocatedOn) || other.allocatedOn == allocatedOn)&&const DeepCollectionEquality().equals(other._allocations, _allocations)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allocatedOn,const DeepCollectionEquality().hash(_allocations),note);

@override
String toString() {
  return 'AllocateRequest(allocatedOn: $allocatedOn, allocations: $allocations, note: $note)';
}


}

/// @nodoc
abstract mixin class _$AllocateRequestCopyWith<$Res> implements $AllocateRequestCopyWith<$Res> {
  factory _$AllocateRequestCopyWith(_AllocateRequest value, $Res Function(_AllocateRequest) _then) = __$AllocateRequestCopyWithImpl;
@override @useResult
$Res call({
 String? allocatedOn, List<AllocationRequest>? allocations, String? note
});




}
/// @nodoc
class __$AllocateRequestCopyWithImpl<$Res>
    implements _$AllocateRequestCopyWith<$Res> {
  __$AllocateRequestCopyWithImpl(this._self, this._then);

  final _AllocateRequest _self;
  final $Res Function(_AllocateRequest) _then;

/// Create a copy of AllocateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocatedOn = freezed,Object? allocations = freezed,Object? note = freezed,}) {
  return _then(_AllocateRequest(
allocatedOn: freezed == allocatedOn ? _self.allocatedOn : allocatedOn // ignore: cast_nullable_to_non_nullable
as String?,allocations: freezed == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<AllocationRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
