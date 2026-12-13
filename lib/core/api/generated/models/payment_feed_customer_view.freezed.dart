// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_feed_customer_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentFeedCustomerView {

 String? get id; String? get name;
/// Create a copy of PaymentFeedCustomerView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentFeedCustomerViewCopyWith<PaymentFeedCustomerView> get copyWith => _$PaymentFeedCustomerViewCopyWithImpl<PaymentFeedCustomerView>(this as PaymentFeedCustomerView, _$identity);

  /// Serializes this PaymentFeedCustomerView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentFeedCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'PaymentFeedCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $PaymentFeedCustomerViewCopyWith<$Res>  {
  factory $PaymentFeedCustomerViewCopyWith(PaymentFeedCustomerView value, $Res Function(PaymentFeedCustomerView) _then) = _$PaymentFeedCustomerViewCopyWithImpl;
@useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class _$PaymentFeedCustomerViewCopyWithImpl<$Res>
    implements $PaymentFeedCustomerViewCopyWith<$Res> {
  _$PaymentFeedCustomerViewCopyWithImpl(this._self, this._then);

  final PaymentFeedCustomerView _self;
  final $Res Function(PaymentFeedCustomerView) _then;

/// Create a copy of PaymentFeedCustomerView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentFeedCustomerView].
extension PaymentFeedCustomerViewPatterns on PaymentFeedCustomerView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentFeedCustomerView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentFeedCustomerView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentFeedCustomerView value)  $default,){
final _that = this;
switch (_that) {
case _PaymentFeedCustomerView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentFeedCustomerView value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentFeedCustomerView() when $default != null:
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
case _PaymentFeedCustomerView() when $default != null:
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
case _PaymentFeedCustomerView():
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
case _PaymentFeedCustomerView() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentFeedCustomerView implements PaymentFeedCustomerView {
  const _PaymentFeedCustomerView({this.id, this.name});
  factory _PaymentFeedCustomerView.fromJson(Map<String, dynamic> json) => _$PaymentFeedCustomerViewFromJson(json);

@override final  String? id;
@override final  String? name;

/// Create a copy of PaymentFeedCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentFeedCustomerViewCopyWith<_PaymentFeedCustomerView> get copyWith => __$PaymentFeedCustomerViewCopyWithImpl<_PaymentFeedCustomerView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentFeedCustomerViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentFeedCustomerView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'PaymentFeedCustomerView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$PaymentFeedCustomerViewCopyWith<$Res> implements $PaymentFeedCustomerViewCopyWith<$Res> {
  factory _$PaymentFeedCustomerViewCopyWith(_PaymentFeedCustomerView value, $Res Function(_PaymentFeedCustomerView) _then) = __$PaymentFeedCustomerViewCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class __$PaymentFeedCustomerViewCopyWithImpl<$Res>
    implements _$PaymentFeedCustomerViewCopyWith<$Res> {
  __$PaymentFeedCustomerViewCopyWithImpl(this._self, this._then);

  final _PaymentFeedCustomerView _self;
  final $Res Function(_PaymentFeedCustomerView) _then;

/// Create a copy of PaymentFeedCustomerView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_PaymentFeedCustomerView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
