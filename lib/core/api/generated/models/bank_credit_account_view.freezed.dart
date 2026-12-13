// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_credit_account_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BankCreditAccountView {

 String? get accountLast4; String? get id; String? get name;
/// Create a copy of BankCreditAccountView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankCreditAccountViewCopyWith<BankCreditAccountView> get copyWith => _$BankCreditAccountViewCopyWithImpl<BankCreditAccountView>(this as BankCreditAccountView, _$identity);

  /// Serializes this BankCreditAccountView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankCreditAccountView&&(identical(other.accountLast4, accountLast4) || other.accountLast4 == accountLast4)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountLast4,id,name);

@override
String toString() {
  return 'BankCreditAccountView(accountLast4: $accountLast4, id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $BankCreditAccountViewCopyWith<$Res>  {
  factory $BankCreditAccountViewCopyWith(BankCreditAccountView value, $Res Function(BankCreditAccountView) _then) = _$BankCreditAccountViewCopyWithImpl;
@useResult
$Res call({
 String? accountLast4, String? id, String? name
});




}
/// @nodoc
class _$BankCreditAccountViewCopyWithImpl<$Res>
    implements $BankCreditAccountViewCopyWith<$Res> {
  _$BankCreditAccountViewCopyWithImpl(this._self, this._then);

  final BankCreditAccountView _self;
  final $Res Function(BankCreditAccountView) _then;

/// Create a copy of BankCreditAccountView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountLast4 = freezed,Object? id = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
accountLast4: freezed == accountLast4 ? _self.accountLast4 : accountLast4 // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankCreditAccountView].
extension BankCreditAccountViewPatterns on BankCreditAccountView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankCreditAccountView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankCreditAccountView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankCreditAccountView value)  $default,){
final _that = this;
switch (_that) {
case _BankCreditAccountView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankCreditAccountView value)?  $default,){
final _that = this;
switch (_that) {
case _BankCreditAccountView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? accountLast4,  String? id,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankCreditAccountView() when $default != null:
return $default(_that.accountLast4,_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? accountLast4,  String? id,  String? name)  $default,) {final _that = this;
switch (_that) {
case _BankCreditAccountView():
return $default(_that.accountLast4,_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? accountLast4,  String? id,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _BankCreditAccountView() when $default != null:
return $default(_that.accountLast4,_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BankCreditAccountView implements BankCreditAccountView {
  const _BankCreditAccountView({this.accountLast4, this.id, this.name});
  factory _BankCreditAccountView.fromJson(Map<String, dynamic> json) => _$BankCreditAccountViewFromJson(json);

@override final  String? accountLast4;
@override final  String? id;
@override final  String? name;

/// Create a copy of BankCreditAccountView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankCreditAccountViewCopyWith<_BankCreditAccountView> get copyWith => __$BankCreditAccountViewCopyWithImpl<_BankCreditAccountView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankCreditAccountViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankCreditAccountView&&(identical(other.accountLast4, accountLast4) || other.accountLast4 == accountLast4)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountLast4,id,name);

@override
String toString() {
  return 'BankCreditAccountView(accountLast4: $accountLast4, id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$BankCreditAccountViewCopyWith<$Res> implements $BankCreditAccountViewCopyWith<$Res> {
  factory _$BankCreditAccountViewCopyWith(_BankCreditAccountView value, $Res Function(_BankCreditAccountView) _then) = __$BankCreditAccountViewCopyWithImpl;
@override @useResult
$Res call({
 String? accountLast4, String? id, String? name
});




}
/// @nodoc
class __$BankCreditAccountViewCopyWithImpl<$Res>
    implements _$BankCreditAccountViewCopyWith<$Res> {
  __$BankCreditAccountViewCopyWithImpl(this._self, this._then);

  final _BankCreditAccountView _self;
  final $Res Function(_BankCreditAccountView) _then;

/// Create a copy of BankCreditAccountView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountLast4 = freezed,Object? id = freezed,Object? name = freezed,}) {
  return _then(_BankCreditAccountView(
accountLast4: freezed == accountLast4 ? _self.accountLast4 : accountLast4 // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
