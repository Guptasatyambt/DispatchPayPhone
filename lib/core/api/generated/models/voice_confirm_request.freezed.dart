// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voice_confirm_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VoiceConfirmRequest {

/// the current revision's <code>proposal.hash</code>
 String? get hash; int? get revision;
/// Create a copy of VoiceConfirmRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceConfirmRequestCopyWith<VoiceConfirmRequest> get copyWith => _$VoiceConfirmRequestCopyWithImpl<VoiceConfirmRequest>(this as VoiceConfirmRequest, _$identity);

  /// Serializes this VoiceConfirmRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceConfirmRequest&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hash,revision);

@override
String toString() {
  return 'VoiceConfirmRequest(hash: $hash, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $VoiceConfirmRequestCopyWith<$Res>  {
  factory $VoiceConfirmRequestCopyWith(VoiceConfirmRequest value, $Res Function(VoiceConfirmRequest) _then) = _$VoiceConfirmRequestCopyWithImpl;
@useResult
$Res call({
 String? hash, int? revision
});




}
/// @nodoc
class _$VoiceConfirmRequestCopyWithImpl<$Res>
    implements $VoiceConfirmRequestCopyWith<$Res> {
  _$VoiceConfirmRequestCopyWithImpl(this._self, this._then);

  final VoiceConfirmRequest _self;
  final $Res Function(VoiceConfirmRequest) _then;

/// Create a copy of VoiceConfirmRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hash = freezed,Object? revision = freezed,}) {
  return _then(_self.copyWith(
hash: freezed == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String?,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [VoiceConfirmRequest].
extension VoiceConfirmRequestPatterns on VoiceConfirmRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceConfirmRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceConfirmRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceConfirmRequest value)  $default,){
final _that = this;
switch (_that) {
case _VoiceConfirmRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceConfirmRequest value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceConfirmRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? hash,  int? revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceConfirmRequest() when $default != null:
return $default(_that.hash,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? hash,  int? revision)  $default,) {final _that = this;
switch (_that) {
case _VoiceConfirmRequest():
return $default(_that.hash,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? hash,  int? revision)?  $default,) {final _that = this;
switch (_that) {
case _VoiceConfirmRequest() when $default != null:
return $default(_that.hash,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VoiceConfirmRequest implements VoiceConfirmRequest {
  const _VoiceConfirmRequest({this.hash, this.revision});
  factory _VoiceConfirmRequest.fromJson(Map<String, dynamic> json) => _$VoiceConfirmRequestFromJson(json);

/// the current revision's <code>proposal.hash</code>
@override final  String? hash;
@override final  int? revision;

/// Create a copy of VoiceConfirmRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceConfirmRequestCopyWith<_VoiceConfirmRequest> get copyWith => __$VoiceConfirmRequestCopyWithImpl<_VoiceConfirmRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VoiceConfirmRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceConfirmRequest&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hash,revision);

@override
String toString() {
  return 'VoiceConfirmRequest(hash: $hash, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$VoiceConfirmRequestCopyWith<$Res> implements $VoiceConfirmRequestCopyWith<$Res> {
  factory _$VoiceConfirmRequestCopyWith(_VoiceConfirmRequest value, $Res Function(_VoiceConfirmRequest) _then) = __$VoiceConfirmRequestCopyWithImpl;
@override @useResult
$Res call({
 String? hash, int? revision
});




}
/// @nodoc
class __$VoiceConfirmRequestCopyWithImpl<$Res>
    implements _$VoiceConfirmRequestCopyWith<$Res> {
  __$VoiceConfirmRequestCopyWithImpl(this._self, this._then);

  final _VoiceConfirmRequest _self;
  final $Res Function(_VoiceConfirmRequest) _then;

/// Create a copy of VoiceConfirmRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hash = freezed,Object? revision = freezed,}) {
  return _then(_VoiceConfirmRequest(
hash: freezed == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String?,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
