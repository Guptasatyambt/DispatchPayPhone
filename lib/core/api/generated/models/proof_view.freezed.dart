// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'proof_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProofView {

 String? get claimId; DateTime? get completedAt; String? get contentType; DateTime? get createdAt; String? get fileName; String? get id; String? get rejectionReason; String? get sha256; int? get sizeBytes; ProofViewStatus? get status;/// where to send the file; only when the proof was just created
 PaymentProofUpload? get upload; String? get uploadedByMembershipId; int? get version;
/// Create a copy of ProofView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProofViewCopyWith<ProofView> get copyWith => _$ProofViewCopyWithImpl<ProofView>(this as ProofView, _$identity);

  /// Serializes this ProofView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProofView&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.id, id) || other.id == id)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.status, status) || other.status == status)&&(identical(other.upload, upload) || other.upload == upload)&&(identical(other.uploadedByMembershipId, uploadedByMembershipId) || other.uploadedByMembershipId == uploadedByMembershipId)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,claimId,completedAt,contentType,createdAt,fileName,id,rejectionReason,sha256,sizeBytes,status,upload,uploadedByMembershipId,version);

@override
String toString() {
  return 'ProofView(claimId: $claimId, completedAt: $completedAt, contentType: $contentType, createdAt: $createdAt, fileName: $fileName, id: $id, rejectionReason: $rejectionReason, sha256: $sha256, sizeBytes: $sizeBytes, status: $status, upload: $upload, uploadedByMembershipId: $uploadedByMembershipId, version: $version)';
}


}

/// @nodoc
abstract mixin class $ProofViewCopyWith<$Res>  {
  factory $ProofViewCopyWith(ProofView value, $Res Function(ProofView) _then) = _$ProofViewCopyWithImpl;
@useResult
$Res call({
 String? claimId, DateTime? completedAt, String? contentType, DateTime? createdAt, String? fileName, String? id, String? rejectionReason, String? sha256, int? sizeBytes, ProofViewStatus? status, PaymentProofUpload? upload, String? uploadedByMembershipId, int? version
});


$PaymentProofUploadCopyWith<$Res>? get upload;

}
/// @nodoc
class _$ProofViewCopyWithImpl<$Res>
    implements $ProofViewCopyWith<$Res> {
  _$ProofViewCopyWithImpl(this._self, this._then);

  final ProofView _self;
  final $Res Function(ProofView) _then;

/// Create a copy of ProofView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? claimId = freezed,Object? completedAt = freezed,Object? contentType = freezed,Object? createdAt = freezed,Object? fileName = freezed,Object? id = freezed,Object? rejectionReason = freezed,Object? sha256 = freezed,Object? sizeBytes = freezed,Object? status = freezed,Object? upload = freezed,Object? uploadedByMembershipId = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,contentType: freezed == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,sha256: freezed == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProofViewStatus?,upload: freezed == upload ? _self.upload : upload // ignore: cast_nullable_to_non_nullable
as PaymentProofUpload?,uploadedByMembershipId: freezed == uploadedByMembershipId ? _self.uploadedByMembershipId : uploadedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ProofView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentProofUploadCopyWith<$Res>? get upload {
    if (_self.upload == null) {
    return null;
  }

  return $PaymentProofUploadCopyWith<$Res>(_self.upload!, (value) {
    return _then(_self.copyWith(upload: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProofView].
extension ProofViewPatterns on ProofView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProofView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProofView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProofView value)  $default,){
final _that = this;
switch (_that) {
case _ProofView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProofView value)?  $default,){
final _that = this;
switch (_that) {
case _ProofView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? claimId,  DateTime? completedAt,  String? contentType,  DateTime? createdAt,  String? fileName,  String? id,  String? rejectionReason,  String? sha256,  int? sizeBytes,  ProofViewStatus? status,  PaymentProofUpload? upload,  String? uploadedByMembershipId,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProofView() when $default != null:
return $default(_that.claimId,_that.completedAt,_that.contentType,_that.createdAt,_that.fileName,_that.id,_that.rejectionReason,_that.sha256,_that.sizeBytes,_that.status,_that.upload,_that.uploadedByMembershipId,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? claimId,  DateTime? completedAt,  String? contentType,  DateTime? createdAt,  String? fileName,  String? id,  String? rejectionReason,  String? sha256,  int? sizeBytes,  ProofViewStatus? status,  PaymentProofUpload? upload,  String? uploadedByMembershipId,  int? version)  $default,) {final _that = this;
switch (_that) {
case _ProofView():
return $default(_that.claimId,_that.completedAt,_that.contentType,_that.createdAt,_that.fileName,_that.id,_that.rejectionReason,_that.sha256,_that.sizeBytes,_that.status,_that.upload,_that.uploadedByMembershipId,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? claimId,  DateTime? completedAt,  String? contentType,  DateTime? createdAt,  String? fileName,  String? id,  String? rejectionReason,  String? sha256,  int? sizeBytes,  ProofViewStatus? status,  PaymentProofUpload? upload,  String? uploadedByMembershipId,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _ProofView() when $default != null:
return $default(_that.claimId,_that.completedAt,_that.contentType,_that.createdAt,_that.fileName,_that.id,_that.rejectionReason,_that.sha256,_that.sizeBytes,_that.status,_that.upload,_that.uploadedByMembershipId,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProofView implements ProofView {
  const _ProofView({this.claimId, this.completedAt, this.contentType, this.createdAt, this.fileName, this.id, this.rejectionReason, this.sha256, this.sizeBytes, this.status, this.upload, this.uploadedByMembershipId, this.version});
  factory _ProofView.fromJson(Map<String, dynamic> json) => _$ProofViewFromJson(json);

@override final  String? claimId;
@override final  DateTime? completedAt;
@override final  String? contentType;
@override final  DateTime? createdAt;
@override final  String? fileName;
@override final  String? id;
@override final  String? rejectionReason;
@override final  String? sha256;
@override final  int? sizeBytes;
@override final  ProofViewStatus? status;
/// where to send the file; only when the proof was just created
@override final  PaymentProofUpload? upload;
@override final  String? uploadedByMembershipId;
@override final  int? version;

/// Create a copy of ProofView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProofViewCopyWith<_ProofView> get copyWith => __$ProofViewCopyWithImpl<_ProofView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProofViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProofView&&(identical(other.claimId, claimId) || other.claimId == claimId)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.id, id) || other.id == id)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.status, status) || other.status == status)&&(identical(other.upload, upload) || other.upload == upload)&&(identical(other.uploadedByMembershipId, uploadedByMembershipId) || other.uploadedByMembershipId == uploadedByMembershipId)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,claimId,completedAt,contentType,createdAt,fileName,id,rejectionReason,sha256,sizeBytes,status,upload,uploadedByMembershipId,version);

@override
String toString() {
  return 'ProofView(claimId: $claimId, completedAt: $completedAt, contentType: $contentType, createdAt: $createdAt, fileName: $fileName, id: $id, rejectionReason: $rejectionReason, sha256: $sha256, sizeBytes: $sizeBytes, status: $status, upload: $upload, uploadedByMembershipId: $uploadedByMembershipId, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ProofViewCopyWith<$Res> implements $ProofViewCopyWith<$Res> {
  factory _$ProofViewCopyWith(_ProofView value, $Res Function(_ProofView) _then) = __$ProofViewCopyWithImpl;
@override @useResult
$Res call({
 String? claimId, DateTime? completedAt, String? contentType, DateTime? createdAt, String? fileName, String? id, String? rejectionReason, String? sha256, int? sizeBytes, ProofViewStatus? status, PaymentProofUpload? upload, String? uploadedByMembershipId, int? version
});


@override $PaymentProofUploadCopyWith<$Res>? get upload;

}
/// @nodoc
class __$ProofViewCopyWithImpl<$Res>
    implements _$ProofViewCopyWith<$Res> {
  __$ProofViewCopyWithImpl(this._self, this._then);

  final _ProofView _self;
  final $Res Function(_ProofView) _then;

/// Create a copy of ProofView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? claimId = freezed,Object? completedAt = freezed,Object? contentType = freezed,Object? createdAt = freezed,Object? fileName = freezed,Object? id = freezed,Object? rejectionReason = freezed,Object? sha256 = freezed,Object? sizeBytes = freezed,Object? status = freezed,Object? upload = freezed,Object? uploadedByMembershipId = freezed,Object? version = freezed,}) {
  return _then(_ProofView(
claimId: freezed == claimId ? _self.claimId : claimId // ignore: cast_nullable_to_non_nullable
as String?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,contentType: freezed == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,sha256: freezed == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProofViewStatus?,upload: freezed == upload ? _self.upload : upload // ignore: cast_nullable_to_non_nullable
as PaymentProofUpload?,uploadedByMembershipId: freezed == uploadedByMembershipId ? _self.uploadedByMembershipId : uploadedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ProofView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentProofUploadCopyWith<$Res>? get upload {
    if (_self.upload == null) {
    return null;
  }

  return $PaymentProofUploadCopyWith<$Res>(_self.upload!, (value) {
    return _then(_self.copyWith(upload: value));
  });
}
}

// dart format on
