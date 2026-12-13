// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cheque_receipt_customer_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChequeReceiptCustomerView {

 String? get id; String? get name;
/// Create a copy of ChequeReceiptCustomerView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChequeReceiptCustomerViewCopyWith<ChequeReceiptCustomerView> get copyWith => _$ChequeReceiptCustomerViewCopyWithImpl<ChequeReceiptCustomerView>(this as ChequeReceiptCustomerView, _$identity);

  /// Serializes this ChequeReceiptCustomerView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChequeReceiptCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'ChequeReceiptCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $ChequeReceiptCustomerViewCopyWith<$Res>  {
  factory $ChequeReceiptCustomerViewCopyWith(ChequeReceiptCustomerView value, $Res Function(ChequeReceiptCustomerView) _then) = _$ChequeReceiptCustomerViewCopyWithImpl;
@useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class _$ChequeReceiptCustomerViewCopyWithImpl<$Res>
    implements $ChequeReceiptCustomerViewCopyWith<$Res> {
  _$ChequeReceiptCustomerViewCopyWithImpl(this._self, this._then);

  final ChequeReceiptCustomerView _self;
  final $Res Function(ChequeReceiptCustomerView) _then;

/// Create a copy of ChequeReceiptCustomerView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChequeReceiptCustomerView].
extension ChequeReceiptCustomerViewPatterns on ChequeReceiptCustomerView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChequeReceiptCustomerView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChequeReceiptCustomerView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChequeReceiptCustomerView value)  $default,){
final _that = this;
switch (_that) {
case _ChequeReceiptCustomerView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChequeReceiptCustomerView value)?  $default,){
final _that = this;
switch (_that) {
case _ChequeReceiptCustomerView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChequeReceiptCustomerView() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name)  $default,) {final _that = this;
switch (_that) {
case _ChequeReceiptCustomerView():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _ChequeReceiptCustomerView() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChequeReceiptCustomerView implements ChequeReceiptCustomerView {
  const _ChequeReceiptCustomerView({this.id, this.name});
  factory _ChequeReceiptCustomerView.fromJson(Map<String, dynamic> json) => _$ChequeReceiptCustomerViewFromJson(json);

@override final  String? id;
@override final  String? name;

/// Create a copy of ChequeReceiptCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChequeReceiptCustomerViewCopyWith<_ChequeReceiptCustomerView> get copyWith => __$ChequeReceiptCustomerViewCopyWithImpl<_ChequeReceiptCustomerView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChequeReceiptCustomerViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChequeReceiptCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'ChequeReceiptCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ChequeReceiptCustomerViewCopyWith<$Res> implements $ChequeReceiptCustomerViewCopyWith<$Res> {
  factory _$ChequeReceiptCustomerViewCopyWith(_ChequeReceiptCustomerView value, $Res Function(_ChequeReceiptCustomerView) _then) = __$ChequeReceiptCustomerViewCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class __$ChequeReceiptCustomerViewCopyWithImpl<$Res>
    implements _$ChequeReceiptCustomerViewCopyWith<$Res> {
  __$ChequeReceiptCustomerViewCopyWithImpl(this._self, this._then);

  final _ChequeReceiptCustomerView _self;
  final $Res Function(_ChequeReceiptCustomerView) _then;

/// Create a copy of ChequeReceiptCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_ChequeReceiptCustomerView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
