// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_invoice_import_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateInvoiceImportRequest {

 String get fileName;/// exact size of the file that will be uploaded
 int get sizeBytes;
/// Create a copy of CreateInvoiceImportRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateInvoiceImportRequestCopyWith<CreateInvoiceImportRequest> get copyWith => _$CreateInvoiceImportRequestCopyWithImpl<CreateInvoiceImportRequest>(this as CreateInvoiceImportRequest, _$identity);

  /// Serializes this CreateInvoiceImportRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateInvoiceImportRequest&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fileName,sizeBytes);

@override
String toString() {
  return 'CreateInvoiceImportRequest(fileName: $fileName, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class $CreateInvoiceImportRequestCopyWith<$Res>  {
  factory $CreateInvoiceImportRequestCopyWith(CreateInvoiceImportRequest value, $Res Function(CreateInvoiceImportRequest) _then) = _$CreateInvoiceImportRequestCopyWithImpl;
@useResult
$Res call({
 String fileName, int sizeBytes
});




}
/// @nodoc
class _$CreateInvoiceImportRequestCopyWithImpl<$Res>
    implements $CreateInvoiceImportRequestCopyWith<$Res> {
  _$CreateInvoiceImportRequestCopyWithImpl(this._self, this._then);

  final CreateInvoiceImportRequest _self;
  final $Res Function(CreateInvoiceImportRequest) _then;

/// Create a copy of CreateInvoiceImportRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fileName = null,Object? sizeBytes = null,}) {
  return _then(_self.copyWith(
fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateInvoiceImportRequest].
extension CreateInvoiceImportRequestPatterns on CreateInvoiceImportRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateInvoiceImportRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateInvoiceImportRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateInvoiceImportRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateInvoiceImportRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateInvoiceImportRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateInvoiceImportRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fileName,  int sizeBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateInvoiceImportRequest() when $default != null:
return $default(_that.fileName,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fileName,  int sizeBytes)  $default,) {final _that = this;
switch (_that) {
case _CreateInvoiceImportRequest():
return $default(_that.fileName,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fileName,  int sizeBytes)?  $default,) {final _that = this;
switch (_that) {
case _CreateInvoiceImportRequest() when $default != null:
return $default(_that.fileName,_that.sizeBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateInvoiceImportRequest implements CreateInvoiceImportRequest {
  const _CreateInvoiceImportRequest({required this.fileName, required this.sizeBytes});
  factory _CreateInvoiceImportRequest.fromJson(Map<String, dynamic> json) => _$CreateInvoiceImportRequestFromJson(json);

@override final  String fileName;
/// exact size of the file that will be uploaded
@override final  int sizeBytes;

/// Create a copy of CreateInvoiceImportRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateInvoiceImportRequestCopyWith<_CreateInvoiceImportRequest> get copyWith => __$CreateInvoiceImportRequestCopyWithImpl<_CreateInvoiceImportRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateInvoiceImportRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateInvoiceImportRequest&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fileName,sizeBytes);

@override
String toString() {
  return 'CreateInvoiceImportRequest(fileName: $fileName, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class _$CreateInvoiceImportRequestCopyWith<$Res> implements $CreateInvoiceImportRequestCopyWith<$Res> {
  factory _$CreateInvoiceImportRequestCopyWith(_CreateInvoiceImportRequest value, $Res Function(_CreateInvoiceImportRequest) _then) = __$CreateInvoiceImportRequestCopyWithImpl;
@override @useResult
$Res call({
 String fileName, int sizeBytes
});




}
/// @nodoc
class __$CreateInvoiceImportRequestCopyWithImpl<$Res>
    implements _$CreateInvoiceImportRequestCopyWith<$Res> {
  __$CreateInvoiceImportRequestCopyWithImpl(this._self, this._then);

  final _CreateInvoiceImportRequest _self;
  final $Res Function(_CreateInvoiceImportRequest) _then;

/// Create a copy of CreateInvoiceImportRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fileName = null,Object? sizeBytes = null,}) {
  return _then(_CreateInvoiceImportRequest(
fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
