// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'link_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LinkRequest {

 InvoiceRequest? get invoice; String? get invoiceId;
/// Create a copy of LinkRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkRequestCopyWith<LinkRequest> get copyWith => _$LinkRequestCopyWithImpl<LinkRequest>(this as LinkRequest, _$identity);

  /// Serializes this LinkRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkRequest&&(identical(other.invoice, invoice) || other.invoice == invoice)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,invoice,invoiceId);

@override
String toString() {
  return 'LinkRequest(invoice: $invoice, invoiceId: $invoiceId)';
}


}

/// @nodoc
abstract mixin class $LinkRequestCopyWith<$Res>  {
  factory $LinkRequestCopyWith(LinkRequest value, $Res Function(LinkRequest) _then) = _$LinkRequestCopyWithImpl;
@useResult
$Res call({
 InvoiceRequest? invoice, String? invoiceId
});


$InvoiceRequestCopyWith<$Res>? get invoice;

}
/// @nodoc
class _$LinkRequestCopyWithImpl<$Res>
    implements $LinkRequestCopyWith<$Res> {
  _$LinkRequestCopyWithImpl(this._self, this._then);

  final LinkRequest _self;
  final $Res Function(LinkRequest) _then;

/// Create a copy of LinkRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? invoice = freezed,Object? invoiceId = freezed,}) {
  return _then(_self.copyWith(
invoice: freezed == invoice ? _self.invoice : invoice // ignore: cast_nullable_to_non_nullable
as InvoiceRequest?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of LinkRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InvoiceRequestCopyWith<$Res>? get invoice {
    if (_self.invoice == null) {
    return null;
  }

  return $InvoiceRequestCopyWith<$Res>(_self.invoice!, (value) {
    return _then(_self.copyWith(invoice: value));
  });
}
}


/// Adds pattern-matching-related methods to [LinkRequest].
extension LinkRequestPatterns on LinkRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LinkRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LinkRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LinkRequest value)  $default,){
final _that = this;
switch (_that) {
case _LinkRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LinkRequest value)?  $default,){
final _that = this;
switch (_that) {
case _LinkRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InvoiceRequest? invoice,  String? invoiceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LinkRequest() when $default != null:
return $default(_that.invoice,_that.invoiceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InvoiceRequest? invoice,  String? invoiceId)  $default,) {final _that = this;
switch (_that) {
case _LinkRequest():
return $default(_that.invoice,_that.invoiceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InvoiceRequest? invoice,  String? invoiceId)?  $default,) {final _that = this;
switch (_that) {
case _LinkRequest() when $default != null:
return $default(_that.invoice,_that.invoiceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LinkRequest implements LinkRequest {
  const _LinkRequest({this.invoice, this.invoiceId});
  factory _LinkRequest.fromJson(Map<String, dynamic> json) => _$LinkRequestFromJson(json);

@override final  InvoiceRequest? invoice;
@override final  String? invoiceId;

/// Create a copy of LinkRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkRequestCopyWith<_LinkRequest> get copyWith => __$LinkRequestCopyWithImpl<_LinkRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LinkRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkRequest&&(identical(other.invoice, invoice) || other.invoice == invoice)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,invoice,invoiceId);

@override
String toString() {
  return 'LinkRequest(invoice: $invoice, invoiceId: $invoiceId)';
}


}

/// @nodoc
abstract mixin class _$LinkRequestCopyWith<$Res> implements $LinkRequestCopyWith<$Res> {
  factory _$LinkRequestCopyWith(_LinkRequest value, $Res Function(_LinkRequest) _then) = __$LinkRequestCopyWithImpl;
@override @useResult
$Res call({
 InvoiceRequest? invoice, String? invoiceId
});


@override $InvoiceRequestCopyWith<$Res>? get invoice;

}
/// @nodoc
class __$LinkRequestCopyWithImpl<$Res>
    implements _$LinkRequestCopyWith<$Res> {
  __$LinkRequestCopyWithImpl(this._self, this._then);

  final _LinkRequest _self;
  final $Res Function(_LinkRequest) _then;

/// Create a copy of LinkRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? invoice = freezed,Object? invoiceId = freezed,}) {
  return _then(_LinkRequest(
invoice: freezed == invoice ? _self.invoice : invoice // ignore: cast_nullable_to_non_nullable
as InvoiceRequest?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of LinkRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InvoiceRequestCopyWith<$Res>? get invoice {
    if (_self.invoice == null) {
    return null;
  }

  return $InvoiceRequestCopyWith<$Res>(_self.invoice!, (value) {
    return _then(_self.copyWith(invoice: value));
  });
}
}

// dart format on
