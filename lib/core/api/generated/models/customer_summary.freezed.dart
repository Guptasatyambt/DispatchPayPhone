// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerSummary {

 String? get contactPerson; String? get id; List<String>? get matchedAliases; String? get name; String? get phone; String? get username;
/// Create a copy of CustomerSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerSummaryCopyWith<CustomerSummary> get copyWith => _$CustomerSummaryCopyWithImpl<CustomerSummary>(this as CustomerSummary, _$identity);

  /// Serializes this CustomerSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerSummary&&(identical(other.contactPerson, contactPerson) || other.contactPerson == contactPerson)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.matchedAliases, matchedAliases)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.username, username) || other.username == username));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,contactPerson,id,const DeepCollectionEquality().hash(matchedAliases),name,phone,username);

@override
String toString() {
  return 'CustomerSummary(contactPerson: $contactPerson, id: $id, matchedAliases: $matchedAliases, name: $name, phone: $phone, username: $username)';
}


}

/// @nodoc
abstract mixin class $CustomerSummaryCopyWith<$Res>  {
  factory $CustomerSummaryCopyWith(CustomerSummary value, $Res Function(CustomerSummary) _then) = _$CustomerSummaryCopyWithImpl;
@useResult
$Res call({
 String? contactPerson, String? id, List<String>? matchedAliases, String? name, String? phone, String? username
});




}
/// @nodoc
class _$CustomerSummaryCopyWithImpl<$Res>
    implements $CustomerSummaryCopyWith<$Res> {
  _$CustomerSummaryCopyWithImpl(this._self, this._then);

  final CustomerSummary _self;
  final $Res Function(CustomerSummary) _then;

/// Create a copy of CustomerSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contactPerson = freezed,Object? id = freezed,Object? matchedAliases = freezed,Object? name = freezed,Object? phone = freezed,Object? username = freezed,}) {
  return _then(_self.copyWith(
contactPerson: freezed == contactPerson ? _self.contactPerson : contactPerson // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,matchedAliases: freezed == matchedAliases ? _self.matchedAliases : matchedAliases // ignore: cast_nullable_to_non_nullable
as List<String>?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerSummary].
extension CustomerSummaryPatterns on CustomerSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerSummary value)  $default,){
final _that = this;
switch (_that) {
case _CustomerSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerSummary value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? contactPerson,  String? id,  List<String>? matchedAliases,  String? name,  String? phone,  String? username)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerSummary() when $default != null:
return $default(_that.contactPerson,_that.id,_that.matchedAliases,_that.name,_that.phone,_that.username);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? contactPerson,  String? id,  List<String>? matchedAliases,  String? name,  String? phone,  String? username)  $default,) {final _that = this;
switch (_that) {
case _CustomerSummary():
return $default(_that.contactPerson,_that.id,_that.matchedAliases,_that.name,_that.phone,_that.username);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? contactPerson,  String? id,  List<String>? matchedAliases,  String? name,  String? phone,  String? username)?  $default,) {final _that = this;
switch (_that) {
case _CustomerSummary() when $default != null:
return $default(_that.contactPerson,_that.id,_that.matchedAliases,_that.name,_that.phone,_that.username);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerSummary implements CustomerSummary {
  const _CustomerSummary({this.contactPerson, this.id, final  List<String>? matchedAliases, this.name, this.phone, this.username}): _matchedAliases = matchedAliases;
  factory _CustomerSummary.fromJson(Map<String, dynamic> json) => _$CustomerSummaryFromJson(json);

@override final  String? contactPerson;
@override final  String? id;
 final  List<String>? _matchedAliases;
@override List<String>? get matchedAliases {
  final value = _matchedAliases;
  if (value == null) return null;
  if (_matchedAliases is EqualUnmodifiableListView) return _matchedAliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? name;
@override final  String? phone;
@override final  String? username;

/// Create a copy of CustomerSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerSummaryCopyWith<_CustomerSummary> get copyWith => __$CustomerSummaryCopyWithImpl<_CustomerSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerSummary&&(identical(other.contactPerson, contactPerson) || other.contactPerson == contactPerson)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._matchedAliases, _matchedAliases)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.username, username) || other.username == username));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,contactPerson,id,const DeepCollectionEquality().hash(_matchedAliases),name,phone,username);

@override
String toString() {
  return 'CustomerSummary(contactPerson: $contactPerson, id: $id, matchedAliases: $matchedAliases, name: $name, phone: $phone, username: $username)';
}


}

/// @nodoc
abstract mixin class _$CustomerSummaryCopyWith<$Res> implements $CustomerSummaryCopyWith<$Res> {
  factory _$CustomerSummaryCopyWith(_CustomerSummary value, $Res Function(_CustomerSummary) _then) = __$CustomerSummaryCopyWithImpl;
@override @useResult
$Res call({
 String? contactPerson, String? id, List<String>? matchedAliases, String? name, String? phone, String? username
});




}
/// @nodoc
class __$CustomerSummaryCopyWithImpl<$Res>
    implements _$CustomerSummaryCopyWith<$Res> {
  __$CustomerSummaryCopyWithImpl(this._self, this._then);

  final _CustomerSummary _self;
  final $Res Function(_CustomerSummary) _then;

/// Create a copy of CustomerSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contactPerson = freezed,Object? id = freezed,Object? matchedAliases = freezed,Object? name = freezed,Object? phone = freezed,Object? username = freezed,}) {
  return _then(_CustomerSummary(
contactPerson: freezed == contactPerson ? _self.contactPerson : contactPerson // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,matchedAliases: freezed == matchedAliases ? _self._matchedAliases : matchedAliases // ignore: cast_nullable_to_non_nullable
as List<String>?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
