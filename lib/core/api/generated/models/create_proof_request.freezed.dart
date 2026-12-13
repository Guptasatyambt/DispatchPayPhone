// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_proof_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateProofRequest {

 String? get claimId;/// one of image/jpeg, image/png, application/pdf
 String? get contentType; String? get fileName;/// the exact size of the file to be uploaded
 int? get sizeBytes;
/// Create a copy of CreateProofRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateProofRequestCopyWith<CreateProofRequest> get copyWith => _$CreateProofRequestCopyWithImpl<CreateProofRequest>(this as CreateProofRequest, _$identity);

  /// Serializes this CreateProofRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateProofRequest&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,claimId,contentType,fileName,sizeBytes);

@override
String toString() {
  return 'CreateProofRequest(claimId: $claimId, contentType: $contentType, fileName: $fileName, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class $CreateProofRequestCopyWith<$Res>  {
  factory $CreateProofRequestCopyWith(CreateProofRequest value, $Res Function(CreateProofRequest) _then) = _$CreateProofRequestCopyWithImpl;
@useResult
$Res call({
 String? claimId, String? contentType, String? fileName, int? sizeBytes
});




}
/// @nodoc
class _$CreateProofRequestCopyWithImpl<$Res>
    implements $CreateProofRequestCopyWith<$Res> {
  _$CreateProofRequestCopyWithImpl(this._self, this._then);

  final CreateProofRequest _self;
  final $Res Function(CreateProofRequest) _then;

/// Create a copy of CreateProofRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? claimId = freezed,Object? contentType = freezed,Object? fileName = freezed,Object? sizeBytes = freezed,}) {
  return _then(_self.copyWith(
claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,contentType: freezed == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateProofRequest].
extension CreateProofRequestPatterns on CreateProofRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateProofRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateProofRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateProofRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateProofRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateProofRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateProofRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? claimId,  String? contentType,  String? fileName,  int? sizeBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateProofRequest() when $default != null:
return $default(_that.claimId,_that.contentType,_that.fileName,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? claimId,  String? contentType,  String? fileName,  int? sizeBytes)  $default,) {final _that = this;
switch (_that) {
case _CreateProofRequest():
return $default(_that.claimId,_that.contentType,_that.fileName,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? claimId,  String? contentType,  String? fileName,  int? sizeBytes)?  $default,) {final _that = this;
switch (_that) {
case _CreateProofRequest() when $default != null:
return $default(_that.claimId,_that.contentType,_that.fileName,_that.sizeBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateProofRequest implements CreateProofRequest {
  const _CreateProofRequest({this.claimId, this.contentType, this.fileName, this.sizeBytes});
  factory _CreateProofRequest.fromJson(Map<String, dynamic> json) => _$CreateProofRequestFromJson(json);

@override final  String? claimId;
/// one of image/jpeg, image/png, application/pdf
@override final  String? contentType;
@override final  String? fileName;
/// the exact size of the file to be uploaded
@override final  int? sizeBytes;

/// Create a copy of CreateProofRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateProofRequestCopyWith<_CreateProofRequest> get copyWith => __$CreateProofRequestCopyWithImpl<_CreateProofRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateProofRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateProofRequest&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,claimId,contentType,fileName,sizeBytes);

@override
String toString() {
  return 'CreateProofRequest(claimId: $claimId, contentType: $contentType, fileName: $fileName, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class _$CreateProofRequestCopyWith<$Res> implements $CreateProofRequestCopyWith<$Res> {
  factory _$CreateProofRequestCopyWith(_CreateProofRequest value, $Res Function(_CreateProofRequest) _then) = __$CreateProofRequestCopyWithImpl;
@override @useResult
$Res call({
 String? claimId, String? contentType, String? fileName, int? sizeBytes
});




}
/// @nodoc
class __$CreateProofRequestCopyWithImpl<$Res>
    implements _$CreateProofRequestCopyWith<$Res> {
  __$CreateProofRequestCopyWithImpl(this._self, this._then);

  final _CreateProofRequest _self;
  final $Res Function(_CreateProofRequest) _then;

/// Create a copy of CreateProofRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? claimId = freezed,Object? contentType = freezed,Object? fileName = freezed,Object? sizeBytes = freezed,}) {
  return _then(_CreateProofRequest(
claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,contentType: freezed == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
