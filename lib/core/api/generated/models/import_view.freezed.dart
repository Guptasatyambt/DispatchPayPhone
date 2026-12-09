// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImportView {

/// the file's columns in file order, once validated
 List<String>? get columns;/// whether <code>POST /commit</code> would be accepted now
 bool? get commitAvailable; DateTime? get committedAt; String? get committedByMembershipId; DateTime? get createdAt; String? get createdByMembershipId; int? get errorRows; Failure? get failure; String? get fileName; String? get id;/// staged rows, only on <code>GET /imports/{id</code>}
 PageResponseRowView? get rows; int? get sizeBytes; ImportViewStatus? get status; int? get totalRows; ImportViewType? get type; DateTime? get updatedAt; DateTime? get validatedAt; String? get validatedByMembershipId;
/// Create a copy of ImportView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportViewCopyWith<ImportView> get copyWith => _$ImportViewCopyWithImpl<ImportView>(this as ImportView, _$identity);

  /// Serializes this ImportView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportView&&const DeepCollectionEquality().equals(other.columns, columns)&&(identical(other.commitAvailable, commitAvailable) || other.commitAvailable == commitAvailable)&&(identical(other.committedAt, committedAt) || other.committedAt == committedAt)&&(identical(other.committedByMembershipId, committedByMembershipId) || other.committedByMembershipId == committedByMembershipId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.errorRows, errorRows) || other.errorRows == errorRows)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.id, id) || other.id == id)&&(identical(other.rows, rows) || other.rows == rows)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalRows, totalRows) || other.totalRows == totalRows)&&(identical(other.type, type) || other.type == type)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.validatedAt, validatedAt) || other.validatedAt == validatedAt)&&(identical(other.validatedByMembershipId, validatedByMembershipId) || other.validatedByMembershipId == validatedByMembershipId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(columns),commitAvailable,committedAt,committedByMembershipId,createdAt,createdByMembershipId,errorRows,failure,fileName,id,rows,sizeBytes,status,totalRows,type,updatedAt,validatedAt,validatedByMembershipId);

@override
String toString() {
  return 'ImportView(columns: $columns, commitAvailable: $commitAvailable, committedAt: $committedAt, committedByMembershipId: $committedByMembershipId, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, errorRows: $errorRows, failure: $failure, fileName: $fileName, id: $id, rows: $rows, sizeBytes: $sizeBytes, status: $status, totalRows: $totalRows, type: $type, updatedAt: $updatedAt, validatedAt: $validatedAt, validatedByMembershipId: $validatedByMembershipId)';
}


}

/// @nodoc
abstract mixin class $ImportViewCopyWith<$Res>  {
  factory $ImportViewCopyWith(ImportView value, $Res Function(ImportView) _then) = _$ImportViewCopyWithImpl;
@useResult
$Res call({
 List<String>? columns, bool? commitAvailable, DateTime? committedAt, String? committedByMembershipId, DateTime? createdAt, String? createdByMembershipId, int? errorRows, Failure? failure, String? fileName, String? id, PageResponseRowView? rows, int? sizeBytes, ImportViewStatus? status, int? totalRows, ImportViewType? type, DateTime? updatedAt, DateTime? validatedAt, String? validatedByMembershipId
});


$FailureCopyWith<$Res>? get failure;$PageResponseRowViewCopyWith<$Res>? get rows;

}
/// @nodoc
class _$ImportViewCopyWithImpl<$Res>
    implements $ImportViewCopyWith<$Res> {
  _$ImportViewCopyWithImpl(this._self, this._then);

  final ImportView _self;
  final $Res Function(ImportView) _then;

/// Create a copy of ImportView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? columns = freezed,Object? commitAvailable = freezed,Object? committedAt = freezed,Object? committedByMembershipId = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? errorRows = freezed,Object? failure = freezed,Object? fileName = freezed,Object? id = freezed,Object? rows = freezed,Object? sizeBytes = freezed,Object? status = freezed,Object? totalRows = freezed,Object? type = freezed,Object? updatedAt = freezed,Object? validatedAt = freezed,Object? validatedByMembershipId = freezed,}) {
  return _then(_self.copyWith(
columns: freezed == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<String>?,commitAvailable: freezed == commitAvailable ? _self.commitAvailable : commitAvailable // ignore: cast_nullable_to_non_nullable
as bool?,committedAt: freezed == committedAt ? _self.committedAt : committedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,committedByMembershipId: freezed == committedByMembershipId ? _self.committedByMembershipId : committedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,errorRows: freezed == errorRows ? _self.errorRows : errorRows // ignore: cast_nullable_to_non_nullable
as int?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as PageResponseRowView?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ImportViewStatus?,totalRows: freezed == totalRows ? _self.totalRows : totalRows // ignore: cast_nullable_to_non_nullable
as int?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ImportViewType?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,validatedAt: freezed == validatedAt ? _self.validatedAt : validatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,validatedByMembershipId: freezed == validatedByMembershipId ? _self.validatedByMembershipId : validatedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ImportView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of ImportView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageResponseRowViewCopyWith<$Res>? get rows {
    if (_self.rows == null) {
    return null;
  }

  return $PageResponseRowViewCopyWith<$Res>(_self.rows!, (value) {
    return _then(_self.copyWith(rows: value));
  });
}
}


/// Adds pattern-matching-related methods to [ImportView].
extension ImportViewPatterns on ImportView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportView value)  $default,){
final _that = this;
switch (_that) {
case _ImportView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportView value)?  $default,){
final _that = this;
switch (_that) {
case _ImportView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String>? columns,  bool? commitAvailable,  DateTime? committedAt,  String? committedByMembershipId,  DateTime? createdAt,  String? createdByMembershipId,  int? errorRows,  Failure? failure,  String? fileName,  String? id,  PageResponseRowView? rows,  int? sizeBytes,  ImportViewStatus? status,  int? totalRows,  ImportViewType? type,  DateTime? updatedAt,  DateTime? validatedAt,  String? validatedByMembershipId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportView() when $default != null:
return $default(_that.columns,_that.commitAvailable,_that.committedAt,_that.committedByMembershipId,_that.createdAt,_that.createdByMembershipId,_that.errorRows,_that.failure,_that.fileName,_that.id,_that.rows,_that.sizeBytes,_that.status,_that.totalRows,_that.type,_that.updatedAt,_that.validatedAt,_that.validatedByMembershipId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String>? columns,  bool? commitAvailable,  DateTime? committedAt,  String? committedByMembershipId,  DateTime? createdAt,  String? createdByMembershipId,  int? errorRows,  Failure? failure,  String? fileName,  String? id,  PageResponseRowView? rows,  int? sizeBytes,  ImportViewStatus? status,  int? totalRows,  ImportViewType? type,  DateTime? updatedAt,  DateTime? validatedAt,  String? validatedByMembershipId)  $default,) {final _that = this;
switch (_that) {
case _ImportView():
return $default(_that.columns,_that.commitAvailable,_that.committedAt,_that.committedByMembershipId,_that.createdAt,_that.createdByMembershipId,_that.errorRows,_that.failure,_that.fileName,_that.id,_that.rows,_that.sizeBytes,_that.status,_that.totalRows,_that.type,_that.updatedAt,_that.validatedAt,_that.validatedByMembershipId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String>? columns,  bool? commitAvailable,  DateTime? committedAt,  String? committedByMembershipId,  DateTime? createdAt,  String? createdByMembershipId,  int? errorRows,  Failure? failure,  String? fileName,  String? id,  PageResponseRowView? rows,  int? sizeBytes,  ImportViewStatus? status,  int? totalRows,  ImportViewType? type,  DateTime? updatedAt,  DateTime? validatedAt,  String? validatedByMembershipId)?  $default,) {final _that = this;
switch (_that) {
case _ImportView() when $default != null:
return $default(_that.columns,_that.commitAvailable,_that.committedAt,_that.committedByMembershipId,_that.createdAt,_that.createdByMembershipId,_that.errorRows,_that.failure,_that.fileName,_that.id,_that.rows,_that.sizeBytes,_that.status,_that.totalRows,_that.type,_that.updatedAt,_that.validatedAt,_that.validatedByMembershipId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportView implements ImportView {
  const _ImportView({final  List<String>? columns, this.commitAvailable, this.committedAt, this.committedByMembershipId, this.createdAt, this.createdByMembershipId, this.errorRows, this.failure, this.fileName, this.id, this.rows, this.sizeBytes, this.status, this.totalRows, this.type, this.updatedAt, this.validatedAt, this.validatedByMembershipId}): _columns = columns;
  factory _ImportView.fromJson(Map<String, dynamic> json) => _$ImportViewFromJson(json);

/// the file's columns in file order, once validated
 final  List<String>? _columns;
/// the file's columns in file order, once validated
@override List<String>? get columns {
  final value = _columns;
  if (value == null) return null;
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// whether <code>POST /commit</code> would be accepted now
@override final  bool? commitAvailable;
@override final  DateTime? committedAt;
@override final  String? committedByMembershipId;
@override final  DateTime? createdAt;
@override final  String? createdByMembershipId;
@override final  int? errorRows;
@override final  Failure? failure;
@override final  String? fileName;
@override final  String? id;
/// staged rows, only on <code>GET /imports/{id</code>}
@override final  PageResponseRowView? rows;
@override final  int? sizeBytes;
@override final  ImportViewStatus? status;
@override final  int? totalRows;
@override final  ImportViewType? type;
@override final  DateTime? updatedAt;
@override final  DateTime? validatedAt;
@override final  String? validatedByMembershipId;

/// Create a copy of ImportView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportViewCopyWith<_ImportView> get copyWith => __$ImportViewCopyWithImpl<_ImportView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportView&&const DeepCollectionEquality().equals(other._columns, _columns)&&(identical(other.commitAvailable, commitAvailable) || other.commitAvailable == commitAvailable)&&(identical(other.committedAt, committedAt) || other.committedAt == committedAt)&&(identical(other.committedByMembershipId, committedByMembershipId) || other.committedByMembershipId == committedByMembershipId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdByMembershipId, createdByMembershipId) || other.createdByMembershipId == createdByMembershipId)&&(identical(other.errorRows, errorRows) || other.errorRows == errorRows)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.id, id) || other.id == id)&&(identical(other.rows, rows) || other.rows == rows)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalRows, totalRows) || other.totalRows == totalRows)&&(identical(other.type, type) || other.type == type)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.validatedAt, validatedAt) || other.validatedAt == validatedAt)&&(identical(other.validatedByMembershipId, validatedByMembershipId) || other.validatedByMembershipId == validatedByMembershipId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_columns),commitAvailable,committedAt,committedByMembershipId,createdAt,createdByMembershipId,errorRows,failure,fileName,id,rows,sizeBytes,status,totalRows,type,updatedAt,validatedAt,validatedByMembershipId);

@override
String toString() {
  return 'ImportView(columns: $columns, commitAvailable: $commitAvailable, committedAt: $committedAt, committedByMembershipId: $committedByMembershipId, createdAt: $createdAt, createdByMembershipId: $createdByMembershipId, errorRows: $errorRows, failure: $failure, fileName: $fileName, id: $id, rows: $rows, sizeBytes: $sizeBytes, status: $status, totalRows: $totalRows, type: $type, updatedAt: $updatedAt, validatedAt: $validatedAt, validatedByMembershipId: $validatedByMembershipId)';
}


}

/// @nodoc
abstract mixin class _$ImportViewCopyWith<$Res> implements $ImportViewCopyWith<$Res> {
  factory _$ImportViewCopyWith(_ImportView value, $Res Function(_ImportView) _then) = __$ImportViewCopyWithImpl;
@override @useResult
$Res call({
 List<String>? columns, bool? commitAvailable, DateTime? committedAt, String? committedByMembershipId, DateTime? createdAt, String? createdByMembershipId, int? errorRows, Failure? failure, String? fileName, String? id, PageResponseRowView? rows, int? sizeBytes, ImportViewStatus? status, int? totalRows, ImportViewType? type, DateTime? updatedAt, DateTime? validatedAt, String? validatedByMembershipId
});


@override $FailureCopyWith<$Res>? get failure;@override $PageResponseRowViewCopyWith<$Res>? get rows;

}
/// @nodoc
class __$ImportViewCopyWithImpl<$Res>
    implements _$ImportViewCopyWith<$Res> {
  __$ImportViewCopyWithImpl(this._self, this._then);

  final _ImportView _self;
  final $Res Function(_ImportView) _then;

/// Create a copy of ImportView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? columns = freezed,Object? commitAvailable = freezed,Object? committedAt = freezed,Object? committedByMembershipId = freezed,Object? createdAt = freezed,Object? createdByMembershipId = freezed,Object? errorRows = freezed,Object? failure = freezed,Object? fileName = freezed,Object? id = freezed,Object? rows = freezed,Object? sizeBytes = freezed,Object? status = freezed,Object? totalRows = freezed,Object? type = freezed,Object? updatedAt = freezed,Object? validatedAt = freezed,Object? validatedByMembershipId = freezed,}) {
  return _then(_ImportView(
columns: freezed == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<String>?,commitAvailable: freezed == commitAvailable ? _self.commitAvailable : commitAvailable // ignore: cast_nullable_to_non_nullable
as bool?,committedAt: freezed == committedAt ? _self.committedAt : committedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,committedByMembershipId: freezed == committedByMembershipId ? _self.committedByMembershipId : committedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdByMembershipId: freezed == createdByMembershipId ? _self.createdByMembershipId : createdByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,errorRows: freezed == errorRows ? _self.errorRows : errorRows // ignore: cast_nullable_to_non_nullable
as int?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as PageResponseRowView?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ImportViewStatus?,totalRows: freezed == totalRows ? _self.totalRows : totalRows // ignore: cast_nullable_to_non_nullable
as int?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ImportViewType?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,validatedAt: freezed == validatedAt ? _self.validatedAt : validatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,validatedByMembershipId: freezed == validatedByMembershipId ? _self.validatedByMembershipId : validatedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ImportView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of ImportView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageResponseRowViewCopyWith<$Res>? get rows {
    if (_self.rows == null) {
    return null;
  }

  return $PageResponseRowViewCopyWith<$Res>(_self.rows!, (value) {
    return _then(_self.copyWith(rows: value));
  });
}
}

// dart format on
