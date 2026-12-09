// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_charge_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvoiceChargeRequest {

 int? get amount; String? get label;/// <code>TAX</code> or <code>OTHER</code>; a tax charge without a label is labelled "Tax"
 String? get type;
/// Create a copy of InvoiceChargeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceChargeRequestCopyWith<InvoiceChargeRequest> get copyWith => _$InvoiceChargeRequestCopyWithImpl<InvoiceChargeRequest>(this as InvoiceChargeRequest, _$identity);

  /// Serializes this InvoiceChargeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceChargeRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,label,type);

@override
String toString() {
  return 'InvoiceChargeRequest(amount: $amount, label: $label, type: $type)';
}


}

/// @nodoc
abstract mixin class $InvoiceChargeRequestCopyWith<$Res>  {
  factory $InvoiceChargeRequestCopyWith(InvoiceChargeRequest value, $Res Function(InvoiceChargeRequest) _then) = _$InvoiceChargeRequestCopyWithImpl;
@useResult
$Res call({
 int? amount, String? label, String? type
});




}
/// @nodoc
class _$InvoiceChargeRequestCopyWithImpl<$Res>
    implements $InvoiceChargeRequestCopyWith<$Res> {
  _$InvoiceChargeRequestCopyWithImpl(this._self, this._then);

  final InvoiceChargeRequest _self;
  final $Res Function(InvoiceChargeRequest) _then;

/// Create a copy of InvoiceChargeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? label = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvoiceChargeRequest].
extension InvoiceChargeRequestPatterns on InvoiceChargeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceChargeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceChargeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceChargeRequest value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceChargeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceChargeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceChargeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? amount,  String? label,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvoiceChargeRequest() when $default != null:
return $default(_that.amount,_that.label,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? amount,  String? label,  String? type)  $default,) {final _that = this;
switch (_that) {
case _InvoiceChargeRequest():
return $default(_that.amount,_that.label,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? amount,  String? label,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _InvoiceChargeRequest() when $default != null:
return $default(_that.amount,_that.label,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvoiceChargeRequest implements InvoiceChargeRequest {
  const _InvoiceChargeRequest({this.amount, this.label, this.type});
  factory _InvoiceChargeRequest.fromJson(Map<String, dynamic> json) => _$InvoiceChargeRequestFromJson(json);

@override final  int? amount;
@override final  String? label;
/// <code>TAX</code> or <code>OTHER</code>; a tax charge without a label is labelled "Tax"
@override final  String? type;

/// Create a copy of InvoiceChargeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceChargeRequestCopyWith<_InvoiceChargeRequest> get copyWith => __$InvoiceChargeRequestCopyWithImpl<_InvoiceChargeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceChargeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceChargeRequest&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,label,type);

@override
String toString() {
  return 'InvoiceChargeRequest(amount: $amount, label: $label, type: $type)';
}


}

/// @nodoc
abstract mixin class _$InvoiceChargeRequestCopyWith<$Res> implements $InvoiceChargeRequestCopyWith<$Res> {
  factory _$InvoiceChargeRequestCopyWith(_InvoiceChargeRequest value, $Res Function(_InvoiceChargeRequest) _then) = __$InvoiceChargeRequestCopyWithImpl;
@override @useResult
$Res call({
 int? amount, String? label, String? type
});




}
/// @nodoc
class __$InvoiceChargeRequestCopyWithImpl<$Res>
    implements _$InvoiceChargeRequestCopyWith<$Res> {
  __$InvoiceChargeRequestCopyWithImpl(this._self, this._then);

  final _InvoiceChargeRequest _self;
  final $Res Function(_InvoiceChargeRequest) _then;

/// Create a copy of InvoiceChargeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? label = freezed,Object? type = freezed,}) {
  return _then(_InvoiceChargeRequest(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
