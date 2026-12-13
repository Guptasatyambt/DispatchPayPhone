// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_receipt_customer_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashReceiptCustomerView {

 String? get id; String? get name;
/// Create a copy of CashReceiptCustomerView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CashReceiptCustomerViewCopyWith<CashReceiptCustomerView> get copyWith => _$CashReceiptCustomerViewCopyWithImpl<CashReceiptCustomerView>(this as CashReceiptCustomerView, _$identity);

  /// Serializes this CashReceiptCustomerView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CashReceiptCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'CashReceiptCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $CashReceiptCustomerViewCopyWith<$Res>  {
  factory $CashReceiptCustomerViewCopyWith(CashReceiptCustomerView value, $Res Function(CashReceiptCustomerView) _then) = _$CashReceiptCustomerViewCopyWithImpl;
@useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class _$CashReceiptCustomerViewCopyWithImpl<$Res>
    implements $CashReceiptCustomerViewCopyWith<$Res> {
  _$CashReceiptCustomerViewCopyWithImpl(this._self, this._then);

  final CashReceiptCustomerView _self;
  final $Res Function(CashReceiptCustomerView) _then;

/// Create a copy of CashReceiptCustomerView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CashReceiptCustomerView].
extension CashReceiptCustomerViewPatterns on CashReceiptCustomerView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CashReceiptCustomerView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CashReceiptCustomerView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CashReceiptCustomerView value)  $default,){
final _that = this;
switch (_that) {
case _CashReceiptCustomerView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CashReceiptCustomerView value)?  $default,){
final _that = this;
switch (_that) {
case _CashReceiptCustomerView() when $default != null:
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
case _CashReceiptCustomerView() when $default != null:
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
case _CashReceiptCustomerView():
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
case _CashReceiptCustomerView() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CashReceiptCustomerView implements CashReceiptCustomerView {
  const _CashReceiptCustomerView({this.id, this.name});
  factory _CashReceiptCustomerView.fromJson(Map<String, dynamic> json) => _$CashReceiptCustomerViewFromJson(json);

@override final  String? id;
@override final  String? name;

/// Create a copy of CashReceiptCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CashReceiptCustomerViewCopyWith<_CashReceiptCustomerView> get copyWith => __$CashReceiptCustomerViewCopyWithImpl<_CashReceiptCustomerView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CashReceiptCustomerViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CashReceiptCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'CashReceiptCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CashReceiptCustomerViewCopyWith<$Res> implements $CashReceiptCustomerViewCopyWith<$Res> {
  factory _$CashReceiptCustomerViewCopyWith(_CashReceiptCustomerView value, $Res Function(_CashReceiptCustomerView) _then) = __$CashReceiptCustomerViewCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class __$CashReceiptCustomerViewCopyWithImpl<$Res>
    implements _$CashReceiptCustomerViewCopyWith<$Res> {
  __$CashReceiptCustomerViewCopyWithImpl(this._self, this._then);

  final _CashReceiptCustomerView _self;
  final $Res Function(_CashReceiptCustomerView) _then;

/// Create a copy of CashReceiptCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_CashReceiptCustomerView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
