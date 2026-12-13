// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_statement_import_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateStatementImportRequest {

 String get bankAccountId; String get fileName;/// exact size of the file that will be uploaded
 int get sizeBytes;
/// Create a copy of CreateStatementImportRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateStatementImportRequestCopyWith<CreateStatementImportRequest> get copyWith => _$CreateStatementImportRequestCopyWithImpl<CreateStatementImportRequest>(this as CreateStatementImportRequest, _$identity);

  /// Serializes this CreateStatementImportRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateStatementImportRequest&&(identical(other.bankAccountId, bankAccountId) || other.bankAccountId == bankAccountId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bankAccountId,fileName,sizeBytes);

@override
String toString() {
  return 'CreateStatementImportRequest(bankAccountId: $bankAccountId, fileName: $fileName, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class $CreateStatementImportRequestCopyWith<$Res>  {
  factory $CreateStatementImportRequestCopyWith(CreateStatementImportRequest value, $Res Function(CreateStatementImportRequest) _then) = _$CreateStatementImportRequestCopyWithImpl;
@useResult
$Res call({
 String bankAccountId, String fileName, int sizeBytes
});




}
/// @nodoc
class _$CreateStatementImportRequestCopyWithImpl<$Res>
    implements $CreateStatementImportRequestCopyWith<$Res> {
  _$CreateStatementImportRequestCopyWithImpl(this._self, this._then);

  final CreateStatementImportRequest _self;
  final $Res Function(CreateStatementImportRequest) _then;

/// Create a copy of CreateStatementImportRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bankAccountId = null,Object? fileName = null,Object? sizeBytes = null,}) {
  return _then(_self.copyWith(
bankAccountId: null == bankAccountId ? _self.bankAccountId : bankAccountId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateStatementImportRequest].
extension CreateStatementImportRequestPatterns on CreateStatementImportRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateStatementImportRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateStatementImportRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateStatementImportRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateStatementImportRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateStatementImportRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateStatementImportRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bankAccountId,  String fileName,  int sizeBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateStatementImportRequest() when $default != null:
return $default(_that.bankAccountId,_that.fileName,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bankAccountId,  String fileName,  int sizeBytes)  $default,) {final _that = this;
switch (_that) {
case _CreateStatementImportRequest():
return $default(_that.bankAccountId,_that.fileName,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bankAccountId,  String fileName,  int sizeBytes)?  $default,) {final _that = this;
switch (_that) {
case _CreateStatementImportRequest() when $default != null:
return $default(_that.bankAccountId,_that.fileName,_that.sizeBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateStatementImportRequest implements CreateStatementImportRequest {
  const _CreateStatementImportRequest({required this.bankAccountId, required this.fileName, required this.sizeBytes});
  factory _CreateStatementImportRequest.fromJson(Map<String, dynamic> json) => _$CreateStatementImportRequestFromJson(json);

@override final  String bankAccountId;
@override final  String fileName;
/// exact size of the file that will be uploaded
@override final  int sizeBytes;

/// Create a copy of CreateStatementImportRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateStatementImportRequestCopyWith<_CreateStatementImportRequest> get copyWith => __$CreateStatementImportRequestCopyWithImpl<_CreateStatementImportRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateStatementImportRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateStatementImportRequest&&(identical(other.bankAccountId, bankAccountId) || other.bankAccountId == bankAccountId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bankAccountId,fileName,sizeBytes);

@override
String toString() {
  return 'CreateStatementImportRequest(bankAccountId: $bankAccountId, fileName: $fileName, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class _$CreateStatementImportRequestCopyWith<$Res> implements $CreateStatementImportRequestCopyWith<$Res> {
  factory _$CreateStatementImportRequestCopyWith(_CreateStatementImportRequest value, $Res Function(_CreateStatementImportRequest) _then) = __$CreateStatementImportRequestCopyWithImpl;
@override @useResult
$Res call({
 String bankAccountId, String fileName, int sizeBytes
});




}
/// @nodoc
class __$CreateStatementImportRequestCopyWithImpl<$Res>
    implements _$CreateStatementImportRequestCopyWith<$Res> {
  __$CreateStatementImportRequestCopyWithImpl(this._self, this._then);

  final _CreateStatementImportRequest _self;
  final $Res Function(_CreateStatementImportRequest) _then;

/// Create a copy of CreateStatementImportRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bankAccountId = null,Object? fileName = null,Object? sizeBytes = null,}) {
  return _then(_CreateStatementImportRequest(
bankAccountId: null == bankAccountId ? _self.bankAccountId : bankAccountId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
