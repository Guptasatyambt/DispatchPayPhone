// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'proof_download.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProofDownload {

 DateTime? get expiresAt; String? get fileName; String? get url;
/// Create a copy of ProofDownload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProofDownloadCopyWith<ProofDownload> get copyWith => _$ProofDownloadCopyWithImpl<ProofDownload>(this as ProofDownload, _$identity);

  /// Serializes this ProofDownload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProofDownload&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expiresAt,fileName,url);

@override
String toString() {
  return 'ProofDownload(expiresAt: $expiresAt, fileName: $fileName, url: $url)';
}


}

/// @nodoc
abstract mixin class $ProofDownloadCopyWith<$Res>  {
  factory $ProofDownloadCopyWith(ProofDownload value, $Res Function(ProofDownload) _then) = _$ProofDownloadCopyWithImpl;
@useResult
$Res call({
 DateTime? expiresAt, String? fileName, String? url
});




}
/// @nodoc
class _$ProofDownloadCopyWithImpl<$Res>
    implements $ProofDownloadCopyWith<$Res> {
  _$ProofDownloadCopyWithImpl(this._self, this._then);

  final ProofDownload _self;
  final $Res Function(ProofDownload) _then;

/// Create a copy of ProofDownload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expiresAt = freezed,Object? fileName = freezed,Object? url = freezed,}) {
  return _then(_self.copyWith(
expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProofDownload].
extension ProofDownloadPatterns on ProofDownload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProofDownload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProofDownload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProofDownload value)  $default,){
final _that = this;
switch (_that) {
case _ProofDownload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProofDownload value)?  $default,){
final _that = this;
switch (_that) {
case _ProofDownload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? expiresAt,  String? fileName,  String? url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProofDownload() when $default != null:
return $default(_that.expiresAt,_that.fileName,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? expiresAt,  String? fileName,  String? url)  $default,) {final _that = this;
switch (_that) {
case _ProofDownload():
return $default(_that.expiresAt,_that.fileName,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? expiresAt,  String? fileName,  String? url)?  $default,) {final _that = this;
switch (_that) {
case _ProofDownload() when $default != null:
return $default(_that.expiresAt,_that.fileName,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProofDownload implements ProofDownload {
  const _ProofDownload({this.expiresAt, this.fileName, this.url});
  factory _ProofDownload.fromJson(Map<String, dynamic> json) => _$ProofDownloadFromJson(json);

@override final  DateTime? expiresAt;
@override final  String? fileName;
@override final  String? url;

/// Create a copy of ProofDownload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProofDownloadCopyWith<_ProofDownload> get copyWith => __$ProofDownloadCopyWithImpl<_ProofDownload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProofDownloadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProofDownload&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expiresAt,fileName,url);

@override
String toString() {
  return 'ProofDownload(expiresAt: $expiresAt, fileName: $fileName, url: $url)';
}


}

/// @nodoc
abstract mixin class _$ProofDownloadCopyWith<$Res> implements $ProofDownloadCopyWith<$Res> {
  factory _$ProofDownloadCopyWith(_ProofDownload value, $Res Function(_ProofDownload) _then) = __$ProofDownloadCopyWithImpl;
@override @useResult
$Res call({
 DateTime? expiresAt, String? fileName, String? url
});




}
/// @nodoc
class __$ProofDownloadCopyWithImpl<$Res>
    implements _$ProofDownloadCopyWith<$Res> {
  __$ProofDownloadCopyWithImpl(this._self, this._then);

  final _ProofDownload _self;
  final $Res Function(_ProofDownload) _then;

/// Create a copy of ProofDownload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expiresAt = freezed,Object? fileName = freezed,Object? url = freezed,}) {
  return _then(_ProofDownload(
expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
