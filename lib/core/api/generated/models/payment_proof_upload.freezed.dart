// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_proof_upload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentProofUpload {

 DateTime? get expiresAt; Map<String, String>? get headers; String? get method; String? get url;
/// Create a copy of PaymentProofUpload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentProofUploadCopyWith<PaymentProofUpload> get copyWith => _$PaymentProofUploadCopyWithImpl<PaymentProofUpload>(this as PaymentProofUpload, _$identity);

  /// Serializes this PaymentProofUpload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentProofUpload&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&const DeepCollectionEquality().equals(other.headers, headers)&&(identical(other.method, method) || other.method == method)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expiresAt,const DeepCollectionEquality().hash(headers),method,url);

@override
String toString() {
  return 'PaymentProofUpload(expiresAt: $expiresAt, headers: $headers, method: $method, url: $url)';
}


}

/// @nodoc
abstract mixin class $PaymentProofUploadCopyWith<$Res>  {
  factory $PaymentProofUploadCopyWith(PaymentProofUpload value, $Res Function(PaymentProofUpload) _then) = _$PaymentProofUploadCopyWithImpl;
@useResult
$Res call({
 DateTime? expiresAt, Map<String, String>? headers, String? method, String? url
});




}
/// @nodoc
class _$PaymentProofUploadCopyWithImpl<$Res>
    implements $PaymentProofUploadCopyWith<$Res> {
  _$PaymentProofUploadCopyWithImpl(this._self, this._then);

  final PaymentProofUpload _self;
  final $Res Function(PaymentProofUpload) _then;

/// Create a copy of PaymentProofUpload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expiresAt = freezed,Object? headers = freezed,Object? method = freezed,Object? url = freezed,}) {
  return _then(_self.copyWith(
expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,headers: freezed == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentProofUpload].
extension PaymentProofUploadPatterns on PaymentProofUpload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentProofUpload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentProofUpload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentProofUpload value)  $default,){
final _that = this;
switch (_that) {
case _PaymentProofUpload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentProofUpload value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentProofUpload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? expiresAt,  Map<String, String>? headers,  String? method,  String? url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentProofUpload() when $default != null:
return $default(_that.expiresAt,_that.headers,_that.method,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? expiresAt,  Map<String, String>? headers,  String? method,  String? url)  $default,) {final _that = this;
switch (_that) {
case _PaymentProofUpload():
return $default(_that.expiresAt,_that.headers,_that.method,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? expiresAt,  Map<String, String>? headers,  String? method,  String? url)?  $default,) {final _that = this;
switch (_that) {
case _PaymentProofUpload() when $default != null:
return $default(_that.expiresAt,_that.headers,_that.method,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentProofUpload implements PaymentProofUpload {
  const _PaymentProofUpload({this.expiresAt, final  Map<String, String>? headers, this.method, this.url}): _headers = headers;
  factory _PaymentProofUpload.fromJson(Map<String, dynamic> json) => _$PaymentProofUploadFromJson(json);

@override final  DateTime? expiresAt;
 final  Map<String, String>? _headers;
@override Map<String, String>? get headers {
  final value = _headers;
  if (value == null) return null;
  if (_headers is EqualUnmodifiableMapView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String? method;
@override final  String? url;

/// Create a copy of PaymentProofUpload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentProofUploadCopyWith<_PaymentProofUpload> get copyWith => __$PaymentProofUploadCopyWithImpl<_PaymentProofUpload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentProofUploadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentProofUpload&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&const DeepCollectionEquality().equals(other._headers, _headers)&&(identical(other.method, method) || other.method == method)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expiresAt,const DeepCollectionEquality().hash(_headers),method,url);

@override
String toString() {
  return 'PaymentProofUpload(expiresAt: $expiresAt, headers: $headers, method: $method, url: $url)';
}


}

/// @nodoc
abstract mixin class _$PaymentProofUploadCopyWith<$Res> implements $PaymentProofUploadCopyWith<$Res> {
  factory _$PaymentProofUploadCopyWith(_PaymentProofUpload value, $Res Function(_PaymentProofUpload) _then) = __$PaymentProofUploadCopyWithImpl;
@override @useResult
$Res call({
 DateTime? expiresAt, Map<String, String>? headers, String? method, String? url
});




}
/// @nodoc
class __$PaymentProofUploadCopyWithImpl<$Res>
    implements _$PaymentProofUploadCopyWith<$Res> {
  __$PaymentProofUploadCopyWithImpl(this._self, this._then);

  final _PaymentProofUpload _self;
  final $Res Function(_PaymentProofUpload) _then;

/// Create a copy of PaymentProofUpload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expiresAt = freezed,Object? headers = freezed,Object? method = freezed,Object? url = freezed,}) {
  return _then(_PaymentProofUpload(
expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,headers: freezed == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
