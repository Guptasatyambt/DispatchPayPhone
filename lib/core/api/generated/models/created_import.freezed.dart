// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'created_import.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatedImport {

 DateTime? get createdAt; String? get fileName; String? get id; int? get sizeBytes; CreatedImportStatus? get status; CreatedImportType? get type; Upload? get upload;
/// Create a copy of CreatedImport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatedImportCopyWith<CreatedImport> get copyWith => _$CreatedImportCopyWithImpl<CreatedImport>(this as CreatedImport, _$identity);

  /// Serializes this CreatedImport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatedImport&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.id, id) || other.id == id)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type)&&(identical(other.upload, upload) || other.upload == upload));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,fileName,id,sizeBytes,status,type,upload);

@override
String toString() {
  return 'CreatedImport(createdAt: $createdAt, fileName: $fileName, id: $id, sizeBytes: $sizeBytes, status: $status, type: $type, upload: $upload)';
}


}

/// @nodoc
abstract mixin class $CreatedImportCopyWith<$Res>  {
  factory $CreatedImportCopyWith(CreatedImport value, $Res Function(CreatedImport) _then) = _$CreatedImportCopyWithImpl;
@useResult
$Res call({
 DateTime? createdAt, String? fileName, String? id, int? sizeBytes, CreatedImportStatus? status, CreatedImportType? type, Upload? upload
});


$UploadCopyWith<$Res>? get upload;

}
/// @nodoc
class _$CreatedImportCopyWithImpl<$Res>
    implements $CreatedImportCopyWith<$Res> {
  _$CreatedImportCopyWithImpl(this._self, this._then);

  final CreatedImport _self;
  final $Res Function(CreatedImport) _then;

/// Create a copy of CreatedImport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createdAt = freezed,Object? fileName = freezed,Object? id = freezed,Object? sizeBytes = freezed,Object? status = freezed,Object? type = freezed,Object? upload = freezed,}) {
  return _then(_self.copyWith(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CreatedImportStatus?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CreatedImportType?,upload: freezed == upload ? _self.upload : upload // ignore: cast_nullable_to_non_nullable
as Upload?,
  ));
}
/// Create a copy of CreatedImport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UploadCopyWith<$Res>? get upload {
    if (_self.upload == null) {
    return null;
  }

  return $UploadCopyWith<$Res>(_self.upload!, (value) {
    return _then(_self.copyWith(upload: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreatedImport].
extension CreatedImportPatterns on CreatedImport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatedImport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatedImport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatedImport value)  $default,){
final _that = this;
switch (_that) {
case _CreatedImport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatedImport value)?  $default,){
final _that = this;
switch (_that) {
case _CreatedImport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? createdAt,  String? fileName,  String? id,  int? sizeBytes,  CreatedImportStatus? status,  CreatedImportType? type,  Upload? upload)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatedImport() when $default != null:
return $default(_that.createdAt,_that.fileName,_that.id,_that.sizeBytes,_that.status,_that.type,_that.upload);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? createdAt,  String? fileName,  String? id,  int? sizeBytes,  CreatedImportStatus? status,  CreatedImportType? type,  Upload? upload)  $default,) {final _that = this;
switch (_that) {
case _CreatedImport():
return $default(_that.createdAt,_that.fileName,_that.id,_that.sizeBytes,_that.status,_that.type,_that.upload);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? createdAt,  String? fileName,  String? id,  int? sizeBytes,  CreatedImportStatus? status,  CreatedImportType? type,  Upload? upload)?  $default,) {final _that = this;
switch (_that) {
case _CreatedImport() when $default != null:
return $default(_that.createdAt,_that.fileName,_that.id,_that.sizeBytes,_that.status,_that.type,_that.upload);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatedImport implements CreatedImport {
  const _CreatedImport({this.createdAt, this.fileName, this.id, this.sizeBytes, this.status, this.type, this.upload});
  factory _CreatedImport.fromJson(Map<String, dynamic> json) => _$CreatedImportFromJson(json);

@override final  DateTime? createdAt;
@override final  String? fileName;
@override final  String? id;
@override final  int? sizeBytes;
@override final  CreatedImportStatus? status;
@override final  CreatedImportType? type;
@override final  Upload? upload;

/// Create a copy of CreatedImport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatedImportCopyWith<_CreatedImport> get copyWith => __$CreatedImportCopyWithImpl<_CreatedImport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatedImportToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatedImport&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.id, id) || other.id == id)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type)&&(identical(other.upload, upload) || other.upload == upload));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,fileName,id,sizeBytes,status,type,upload);

@override
String toString() {
  return 'CreatedImport(createdAt: $createdAt, fileName: $fileName, id: $id, sizeBytes: $sizeBytes, status: $status, type: $type, upload: $upload)';
}


}

/// @nodoc
abstract mixin class _$CreatedImportCopyWith<$Res> implements $CreatedImportCopyWith<$Res> {
  factory _$CreatedImportCopyWith(_CreatedImport value, $Res Function(_CreatedImport) _then) = __$CreatedImportCopyWithImpl;
@override @useResult
$Res call({
 DateTime? createdAt, String? fileName, String? id, int? sizeBytes, CreatedImportStatus? status, CreatedImportType? type, Upload? upload
});


@override $UploadCopyWith<$Res>? get upload;

}
/// @nodoc
class __$CreatedImportCopyWithImpl<$Res>
    implements _$CreatedImportCopyWith<$Res> {
  __$CreatedImportCopyWithImpl(this._self, this._then);

  final _CreatedImport _self;
  final $Res Function(_CreatedImport) _then;

/// Create a copy of CreatedImport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createdAt = freezed,Object? fileName = freezed,Object? id = freezed,Object? sizeBytes = freezed,Object? status = freezed,Object? type = freezed,Object? upload = freezed,}) {
  return _then(_CreatedImport(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CreatedImportStatus?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CreatedImportType?,upload: freezed == upload ? _self.upload : upload // ignore: cast_nullable_to_non_nullable
as Upload?,
  ));
}

/// Create a copy of CreatedImport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UploadCopyWith<$Res>? get upload {
    if (_self.upload == null) {
    return null;
  }

  return $UploadCopyWith<$Res>(_self.upload!, (value) {
    return _then(_self.copyWith(upload: value));
  });
}
}

// dart format on
