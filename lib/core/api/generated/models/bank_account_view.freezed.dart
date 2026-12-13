// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_account_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BankAccountView {

 String? get accountLast4; bool? get archived; String? get bankName; DateTime? get createdAt; String? get id; String? get name; int? get version;
/// Create a copy of BankAccountView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankAccountViewCopyWith<BankAccountView> get copyWith => _$BankAccountViewCopyWithImpl<BankAccountView>(this as BankAccountView, _$identity);

  /// Serializes this BankAccountView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankAccountView&&(identical(other.accountLast4, accountLast4) || other.accountLast4 == accountLast4)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountLast4,archived,bankName,createdAt,id,name,version);

@override
String toString() {
  return 'BankAccountView(accountLast4: $accountLast4, archived: $archived, bankName: $bankName, createdAt: $createdAt, id: $id, name: $name, version: $version)';
}


}

/// @nodoc
abstract mixin class $BankAccountViewCopyWith<$Res>  {
  factory $BankAccountViewCopyWith(BankAccountView value, $Res Function(BankAccountView) _then) = _$BankAccountViewCopyWithImpl;
@useResult
$Res call({
 String? accountLast4, bool? archived, String? bankName, DateTime? createdAt, String? id, String? name, int? version
});




}
/// @nodoc
class _$BankAccountViewCopyWithImpl<$Res>
    implements $BankAccountViewCopyWith<$Res> {
  _$BankAccountViewCopyWithImpl(this._self, this._then);

  final BankAccountView _self;
  final $Res Function(BankAccountView) _then;

/// Create a copy of BankAccountView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountLast4 = freezed,Object? archived = freezed,Object? bankName = freezed,Object? createdAt = freezed,Object? id = freezed,Object? name = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
accountLast4: freezed == accountLast4 ? _self.accountLast4 : accountLast4 // ignore: cast_nullable_to_non_nullable
as String?,archived: freezed == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankAccountView].
extension BankAccountViewPatterns on BankAccountView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankAccountView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankAccountView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankAccountView value)  $default,){
final _that = this;
switch (_that) {
case _BankAccountView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankAccountView value)?  $default,){
final _that = this;
switch (_that) {
case _BankAccountView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? accountLast4,  bool? archived,  String? bankName,  DateTime? createdAt,  String? id,  String? name,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankAccountView() when $default != null:
return $default(_that.accountLast4,_that.archived,_that.bankName,_that.createdAt,_that.id,_that.name,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? accountLast4,  bool? archived,  String? bankName,  DateTime? createdAt,  String? id,  String? name,  int? version)  $default,) {final _that = this;
switch (_that) {
case _BankAccountView():
return $default(_that.accountLast4,_that.archived,_that.bankName,_that.createdAt,_that.id,_that.name,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? accountLast4,  bool? archived,  String? bankName,  DateTime? createdAt,  String? id,  String? name,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _BankAccountView() when $default != null:
return $default(_that.accountLast4,_that.archived,_that.bankName,_that.createdAt,_that.id,_that.name,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BankAccountView implements BankAccountView {
  const _BankAccountView({this.accountLast4, this.archived, this.bankName, this.createdAt, this.id, this.name, this.version});
  factory _BankAccountView.fromJson(Map<String, dynamic> json) => _$BankAccountViewFromJson(json);

@override final  String? accountLast4;
@override final  bool? archived;
@override final  String? bankName;
@override final  DateTime? createdAt;
@override final  String? id;
@override final  String? name;
@override final  int? version;

/// Create a copy of BankAccountView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankAccountViewCopyWith<_BankAccountView> get copyWith => __$BankAccountViewCopyWithImpl<_BankAccountView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankAccountViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankAccountView&&(identical(other.accountLast4, accountLast4) || other.accountLast4 == accountLast4)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountLast4,archived,bankName,createdAt,id,name,version);

@override
String toString() {
  return 'BankAccountView(accountLast4: $accountLast4, archived: $archived, bankName: $bankName, createdAt: $createdAt, id: $id, name: $name, version: $version)';
}


}

/// @nodoc
abstract mixin class _$BankAccountViewCopyWith<$Res> implements $BankAccountViewCopyWith<$Res> {
  factory _$BankAccountViewCopyWith(_BankAccountView value, $Res Function(_BankAccountView) _then) = __$BankAccountViewCopyWithImpl;
@override @useResult
$Res call({
 String? accountLast4, bool? archived, String? bankName, DateTime? createdAt, String? id, String? name, int? version
});




}
/// @nodoc
class __$BankAccountViewCopyWithImpl<$Res>
    implements _$BankAccountViewCopyWith<$Res> {
  __$BankAccountViewCopyWithImpl(this._self, this._then);

  final _BankAccountView _self;
  final $Res Function(_BankAccountView) _then;

/// Create a copy of BankAccountView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountLast4 = freezed,Object? archived = freezed,Object? bankName = freezed,Object? createdAt = freezed,Object? id = freezed,Object? name = freezed,Object? version = freezed,}) {
  return _then(_BankAccountView(
accountLast4: freezed == accountLast4 ? _self.accountLast4 : accountLast4 // ignore: cast_nullable_to_non_nullable
as String?,archived: freezed == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
