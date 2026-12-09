// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_add_alias_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerAddAliasRequest {

 String get alias;
/// Create a copy of CustomerAddAliasRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerAddAliasRequestCopyWith<CustomerAddAliasRequest> get copyWith => _$CustomerAddAliasRequestCopyWithImpl<CustomerAddAliasRequest>(this as CustomerAddAliasRequest, _$identity);

  /// Serializes this CustomerAddAliasRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerAddAliasRequest&&(identical(other.alias, alias) || other.alias == alias));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,alias);

@override
String toString() {
  return 'CustomerAddAliasRequest(alias: $alias)';
}


}

/// @nodoc
abstract mixin class $CustomerAddAliasRequestCopyWith<$Res>  {
  factory $CustomerAddAliasRequestCopyWith(CustomerAddAliasRequest value, $Res Function(CustomerAddAliasRequest) _then) = _$CustomerAddAliasRequestCopyWithImpl;
@useResult
$Res call({
 String alias
});




}
/// @nodoc
class _$CustomerAddAliasRequestCopyWithImpl<$Res>
    implements $CustomerAddAliasRequestCopyWith<$Res> {
  _$CustomerAddAliasRequestCopyWithImpl(this._self, this._then);

  final CustomerAddAliasRequest _self;
  final $Res Function(CustomerAddAliasRequest) _then;

/// Create a copy of CustomerAddAliasRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? alias = null,}) {
  return _then(_self.copyWith(
alias: null == alias ? _self.alias : alias // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerAddAliasRequest].
extension CustomerAddAliasRequestPatterns on CustomerAddAliasRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerAddAliasRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerAddAliasRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerAddAliasRequest value)  $default,){
final _that = this;
switch (_that) {
case _CustomerAddAliasRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerAddAliasRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerAddAliasRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String alias)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerAddAliasRequest() when $default != null:
return $default(_that.alias);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String alias)  $default,) {final _that = this;
switch (_that) {
case _CustomerAddAliasRequest():
return $default(_that.alias);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String alias)?  $default,) {final _that = this;
switch (_that) {
case _CustomerAddAliasRequest() when $default != null:
return $default(_that.alias);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerAddAliasRequest implements CustomerAddAliasRequest {
  const _CustomerAddAliasRequest({required this.alias});
  factory _CustomerAddAliasRequest.fromJson(Map<String, dynamic> json) => _$CustomerAddAliasRequestFromJson(json);

@override final  String alias;

/// Create a copy of CustomerAddAliasRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerAddAliasRequestCopyWith<_CustomerAddAliasRequest> get copyWith => __$CustomerAddAliasRequestCopyWithImpl<_CustomerAddAliasRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerAddAliasRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerAddAliasRequest&&(identical(other.alias, alias) || other.alias == alias));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,alias);

@override
String toString() {
  return 'CustomerAddAliasRequest(alias: $alias)';
}


}

/// @nodoc
abstract mixin class _$CustomerAddAliasRequestCopyWith<$Res> implements $CustomerAddAliasRequestCopyWith<$Res> {
  factory _$CustomerAddAliasRequestCopyWith(_CustomerAddAliasRequest value, $Res Function(_CustomerAddAliasRequest) _then) = __$CustomerAddAliasRequestCopyWithImpl;
@override @useResult
$Res call({
 String alias
});




}
/// @nodoc
class __$CustomerAddAliasRequestCopyWithImpl<$Res>
    implements _$CustomerAddAliasRequestCopyWith<$Res> {
  __$CustomerAddAliasRequestCopyWithImpl(this._self, this._then);

  final _CustomerAddAliasRequest _self;
  final $Res Function(_CustomerAddAliasRequest) _then;

/// Create a copy of CustomerAddAliasRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? alias = null,}) {
  return _then(_CustomerAddAliasRequest(
alias: null == alias ? _self.alias : alias // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
