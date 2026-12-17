// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExportView {

 String? get asOf; DateTime? get createdAt;/// a short-lived link while READY; <code>null</code> otherwise
 String? get downloadUrl; DateTime? get downloadUrlExpiresAt; String? get errorCode; String? get errorMessage; DateTime? get expiresAt; String? get fileName; DateTime? get finishedAt; String? get id; ExportViewReport? get report; String? get requestedByMembershipId; int? get rowCount; ExportViewStatus? get status;
/// Create a copy of ExportView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportViewCopyWith<ExportView> get copyWith => _$ExportViewCopyWithImpl<ExportView>(this as ExportView, _$identity);

  /// Serializes this ExportView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportView&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.downloadUrl, downloadUrl) || other.downloadUrl == downloadUrl)&&(identical(other.downloadUrlExpiresAt, downloadUrlExpiresAt) || other.downloadUrlExpiresAt == downloadUrlExpiresAt)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.report, report) || other.report == report)&&(identical(other.requestedByMembershipId, requestedByMembershipId) || other.requestedByMembershipId == requestedByMembershipId)&&(identical(other.rowCount, rowCount) || other.rowCount == rowCount)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,createdAt,downloadUrl,downloadUrlExpiresAt,errorCode,errorMessage,expiresAt,fileName,finishedAt,id,report,requestedByMembershipId,rowCount,status);

@override
String toString() {
  return 'ExportView(asOf: $asOf, createdAt: $createdAt, downloadUrl: $downloadUrl, downloadUrlExpiresAt: $downloadUrlExpiresAt, errorCode: $errorCode, errorMessage: $errorMessage, expiresAt: $expiresAt, fileName: $fileName, finishedAt: $finishedAt, id: $id, report: $report, requestedByMembershipId: $requestedByMembershipId, rowCount: $rowCount, status: $status)';
}


}

/// @nodoc
abstract mixin class $ExportViewCopyWith<$Res>  {
  factory $ExportViewCopyWith(ExportView value, $Res Function(ExportView) _then) = _$ExportViewCopyWithImpl;
@useResult
$Res call({
 String? asOf, DateTime? createdAt, String? downloadUrl, DateTime? downloadUrlExpiresAt, String? errorCode, String? errorMessage, DateTime? expiresAt, String? fileName, DateTime? finishedAt, String? id, ExportViewReport? report, String? requestedByMembershipId, int? rowCount, ExportViewStatus? status
});




}
/// @nodoc
class _$ExportViewCopyWithImpl<$Res>
    implements $ExportViewCopyWith<$Res> {
  _$ExportViewCopyWithImpl(this._self, this._then);

  final ExportView _self;
  final $Res Function(ExportView) _then;

/// Create a copy of ExportView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asOf = freezed,Object? createdAt = freezed,Object? downloadUrl = freezed,Object? downloadUrlExpiresAt = freezed,Object? errorCode = freezed,Object? errorMessage = freezed,Object? expiresAt = freezed,Object? fileName = freezed,Object? finishedAt = freezed,Object? id = freezed,Object? report = freezed,Object? requestedByMembershipId = freezed,Object? rowCount = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,downloadUrl: freezed == downloadUrl ? _self.downloadUrl : downloadUrl // ignore: cast_nullable_to_non_nullable
as String?,downloadUrlExpiresAt: freezed == downloadUrlExpiresAt ? _self.downloadUrlExpiresAt : downloadUrlExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as ExportViewReport?,requestedByMembershipId: freezed == requestedByMembershipId ? _self.requestedByMembershipId : requestedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,rowCount: freezed == rowCount ? _self.rowCount : rowCount // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExportViewStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExportView].
extension ExportViewPatterns on ExportView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExportView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExportView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExportView value)  $default,){
final _that = this;
switch (_that) {
case _ExportView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExportView value)?  $default,){
final _that = this;
switch (_that) {
case _ExportView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? asOf,  DateTime? createdAt,  String? downloadUrl,  DateTime? downloadUrlExpiresAt,  String? errorCode,  String? errorMessage,  DateTime? expiresAt,  String? fileName,  DateTime? finishedAt,  String? id,  ExportViewReport? report,  String? requestedByMembershipId,  int? rowCount,  ExportViewStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExportView() when $default != null:
return $default(_that.asOf,_that.createdAt,_that.downloadUrl,_that.downloadUrlExpiresAt,_that.errorCode,_that.errorMessage,_that.expiresAt,_that.fileName,_that.finishedAt,_that.id,_that.report,_that.requestedByMembershipId,_that.rowCount,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? asOf,  DateTime? createdAt,  String? downloadUrl,  DateTime? downloadUrlExpiresAt,  String? errorCode,  String? errorMessage,  DateTime? expiresAt,  String? fileName,  DateTime? finishedAt,  String? id,  ExportViewReport? report,  String? requestedByMembershipId,  int? rowCount,  ExportViewStatus? status)  $default,) {final _that = this;
switch (_that) {
case _ExportView():
return $default(_that.asOf,_that.createdAt,_that.downloadUrl,_that.downloadUrlExpiresAt,_that.errorCode,_that.errorMessage,_that.expiresAt,_that.fileName,_that.finishedAt,_that.id,_that.report,_that.requestedByMembershipId,_that.rowCount,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? asOf,  DateTime? createdAt,  String? downloadUrl,  DateTime? downloadUrlExpiresAt,  String? errorCode,  String? errorMessage,  DateTime? expiresAt,  String? fileName,  DateTime? finishedAt,  String? id,  ExportViewReport? report,  String? requestedByMembershipId,  int? rowCount,  ExportViewStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _ExportView() when $default != null:
return $default(_that.asOf,_that.createdAt,_that.downloadUrl,_that.downloadUrlExpiresAt,_that.errorCode,_that.errorMessage,_that.expiresAt,_that.fileName,_that.finishedAt,_that.id,_that.report,_that.requestedByMembershipId,_that.rowCount,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExportView implements ExportView {
  const _ExportView({this.asOf, this.createdAt, this.downloadUrl, this.downloadUrlExpiresAt, this.errorCode, this.errorMessage, this.expiresAt, this.fileName, this.finishedAt, this.id, this.report, this.requestedByMembershipId, this.rowCount, this.status});
  factory _ExportView.fromJson(Map<String, dynamic> json) => _$ExportViewFromJson(json);

@override final  String? asOf;
@override final  DateTime? createdAt;
/// a short-lived link while READY; <code>null</code> otherwise
@override final  String? downloadUrl;
@override final  DateTime? downloadUrlExpiresAt;
@override final  String? errorCode;
@override final  String? errorMessage;
@override final  DateTime? expiresAt;
@override final  String? fileName;
@override final  DateTime? finishedAt;
@override final  String? id;
@override final  ExportViewReport? report;
@override final  String? requestedByMembershipId;
@override final  int? rowCount;
@override final  ExportViewStatus? status;

/// Create a copy of ExportView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExportViewCopyWith<_ExportView> get copyWith => __$ExportViewCopyWithImpl<_ExportView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExportViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExportView&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.downloadUrl, downloadUrl) || other.downloadUrl == downloadUrl)&&(identical(other.downloadUrlExpiresAt, downloadUrlExpiresAt) || other.downloadUrlExpiresAt == downloadUrlExpiresAt)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.report, report) || other.report == report)&&(identical(other.requestedByMembershipId, requestedByMembershipId) || other.requestedByMembershipId == requestedByMembershipId)&&(identical(other.rowCount, rowCount) || other.rowCount == rowCount)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,createdAt,downloadUrl,downloadUrlExpiresAt,errorCode,errorMessage,expiresAt,fileName,finishedAt,id,report,requestedByMembershipId,rowCount,status);

@override
String toString() {
  return 'ExportView(asOf: $asOf, createdAt: $createdAt, downloadUrl: $downloadUrl, downloadUrlExpiresAt: $downloadUrlExpiresAt, errorCode: $errorCode, errorMessage: $errorMessage, expiresAt: $expiresAt, fileName: $fileName, finishedAt: $finishedAt, id: $id, report: $report, requestedByMembershipId: $requestedByMembershipId, rowCount: $rowCount, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ExportViewCopyWith<$Res> implements $ExportViewCopyWith<$Res> {
  factory _$ExportViewCopyWith(_ExportView value, $Res Function(_ExportView) _then) = __$ExportViewCopyWithImpl;
@override @useResult
$Res call({
 String? asOf, DateTime? createdAt, String? downloadUrl, DateTime? downloadUrlExpiresAt, String? errorCode, String? errorMessage, DateTime? expiresAt, String? fileName, DateTime? finishedAt, String? id, ExportViewReport? report, String? requestedByMembershipId, int? rowCount, ExportViewStatus? status
});




}
/// @nodoc
class __$ExportViewCopyWithImpl<$Res>
    implements _$ExportViewCopyWith<$Res> {
  __$ExportViewCopyWithImpl(this._self, this._then);

  final _ExportView _self;
  final $Res Function(_ExportView) _then;

/// Create a copy of ExportView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asOf = freezed,Object? createdAt = freezed,Object? downloadUrl = freezed,Object? downloadUrlExpiresAt = freezed,Object? errorCode = freezed,Object? errorMessage = freezed,Object? expiresAt = freezed,Object? fileName = freezed,Object? finishedAt = freezed,Object? id = freezed,Object? report = freezed,Object? requestedByMembershipId = freezed,Object? rowCount = freezed,Object? status = freezed,}) {
  return _then(_ExportView(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,downloadUrl: freezed == downloadUrl ? _self.downloadUrl : downloadUrl // ignore: cast_nullable_to_non_nullable
as String?,downloadUrlExpiresAt: freezed == downloadUrlExpiresAt ? _self.downloadUrlExpiresAt : downloadUrlExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as ExportViewReport?,requestedByMembershipId: freezed == requestedByMembershipId ? _self.requestedByMembershipId : requestedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,rowCount: freezed == rowCount ? _self.rowCount : rowCount // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExportViewStatus?,
  ));
}


}

// dart format on
