// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_credit_customer_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BankCreditCustomerView {

 String? get id; String? get name;
/// Create a copy of BankCreditCustomerView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankCreditCustomerViewCopyWith<BankCreditCustomerView> get copyWith => _$BankCreditCustomerViewCopyWithImpl<BankCreditCustomerView>(this as BankCreditCustomerView, _$identity);

  /// Serializes this BankCreditCustomerView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankCreditCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'BankCreditCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $BankCreditCustomerViewCopyWith<$Res>  {
  factory $BankCreditCustomerViewCopyWith(BankCreditCustomerView value, $Res Function(BankCreditCustomerView) _then) = _$BankCreditCustomerViewCopyWithImpl;
@useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class _$BankCreditCustomerViewCopyWithImpl<$Res>
    implements $BankCreditCustomerViewCopyWith<$Res> {
  _$BankCreditCustomerViewCopyWithImpl(this._self, this._then);

  final BankCreditCustomerView _self;
  final $Res Function(BankCreditCustomerView) _then;

/// Create a copy of BankCreditCustomerView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankCreditCustomerView].
extension BankCreditCustomerViewPatterns on BankCreditCustomerView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankCreditCustomerView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankCreditCustomerView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankCreditCustomerView value)  $default,){
final _that = this;
switch (_that) {
case _BankCreditCustomerView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankCreditCustomerView value)?  $default,){
final _that = this;
switch (_that) {
case _BankCreditCustomerView() when $default != null:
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
case _BankCreditCustomerView() when $default != null:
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
case _BankCreditCustomerView():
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
case _BankCreditCustomerView() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BankCreditCustomerView implements BankCreditCustomerView {
  const _BankCreditCustomerView({this.id, this.name});
  factory _BankCreditCustomerView.fromJson(Map<String, dynamic> json) => _$BankCreditCustomerViewFromJson(json);

@override final  String? id;
@override final  String? name;

/// Create a copy of BankCreditCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankCreditCustomerViewCopyWith<_BankCreditCustomerView> get copyWith => __$BankCreditCustomerViewCopyWithImpl<_BankCreditCustomerView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankCreditCustomerViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankCreditCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'BankCreditCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$BankCreditCustomerViewCopyWith<$Res> implements $BankCreditCustomerViewCopyWith<$Res> {
  factory _$BankCreditCustomerViewCopyWith(_BankCreditCustomerView value, $Res Function(_BankCreditCustomerView) _then) = __$BankCreditCustomerViewCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class __$BankCreditCustomerViewCopyWithImpl<$Res>
    implements _$BankCreditCustomerViewCopyWith<$Res> {
  __$BankCreditCustomerViewCopyWithImpl(this._self, this._then);

  final _BankCreditCustomerView _self;
  final $Res Function(_BankCreditCustomerView) _then;

/// Create a copy of BankCreditCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_BankCreditCustomerView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
