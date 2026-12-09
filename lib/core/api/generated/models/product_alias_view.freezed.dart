// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_alias_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductAliasView {

 String? get alias; DateTime? get approvedAt; String? get approvedByMembershipId; String? get id;
/// Create a copy of ProductAliasView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductAliasViewCopyWith<ProductAliasView> get copyWith => _$ProductAliasViewCopyWithImpl<ProductAliasView>(this as ProductAliasView, _$identity);

  /// Serializes this ProductAliasView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductAliasView&&(identical(other.alias, alias) || other.alias == alias)&&(identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt)&&(identical(other.approvedByMembershipId, approvedByMembershipId) || other.approvedByMembershipId == approvedByMembershipId)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,alias,approvedAt,approvedByMembershipId,id);

@override
String toString() {
  return 'ProductAliasView(alias: $alias, approvedAt: $approvedAt, approvedByMembershipId: $approvedByMembershipId, id: $id)';
}


}

/// @nodoc
abstract mixin class $ProductAliasViewCopyWith<$Res>  {
  factory $ProductAliasViewCopyWith(ProductAliasView value, $Res Function(ProductAliasView) _then) = _$ProductAliasViewCopyWithImpl;
@useResult
$Res call({
 String? alias, DateTime? approvedAt, String? approvedByMembershipId, String? id
});




}
/// @nodoc
class _$ProductAliasViewCopyWithImpl<$Res>
    implements $ProductAliasViewCopyWith<$Res> {
  _$ProductAliasViewCopyWithImpl(this._self, this._then);

  final ProductAliasView _self;
  final $Res Function(ProductAliasView) _then;

/// Create a copy of ProductAliasView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? alias = freezed,Object? approvedAt = freezed,Object? approvedByMembershipId = freezed,Object? id = freezed,}) {
  return _then(_self.copyWith(
alias: freezed == alias ? _self.alias : alias // ignore: cast_nullable_to_non_nullable
as String?,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,approvedByMembershipId: freezed == approvedByMembershipId ? _self.approvedByMembershipId : approvedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductAliasView].
extension ProductAliasViewPatterns on ProductAliasView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductAliasView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductAliasView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductAliasView value)  $default,){
final _that = this;
switch (_that) {
case _ProductAliasView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductAliasView value)?  $default,){
final _that = this;
switch (_that) {
case _ProductAliasView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? alias,  DateTime? approvedAt,  String? approvedByMembershipId,  String? id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductAliasView() when $default != null:
return $default(_that.alias,_that.approvedAt,_that.approvedByMembershipId,_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? alias,  DateTime? approvedAt,  String? approvedByMembershipId,  String? id)  $default,) {final _that = this;
switch (_that) {
case _ProductAliasView():
return $default(_that.alias,_that.approvedAt,_that.approvedByMembershipId,_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? alias,  DateTime? approvedAt,  String? approvedByMembershipId,  String? id)?  $default,) {final _that = this;
switch (_that) {
case _ProductAliasView() when $default != null:
return $default(_that.alias,_that.approvedAt,_that.approvedByMembershipId,_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductAliasView implements ProductAliasView {
  const _ProductAliasView({this.alias, this.approvedAt, this.approvedByMembershipId, this.id});
  factory _ProductAliasView.fromJson(Map<String, dynamic> json) => _$ProductAliasViewFromJson(json);

@override final  String? alias;
@override final  DateTime? approvedAt;
@override final  String? approvedByMembershipId;
@override final  String? id;

/// Create a copy of ProductAliasView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductAliasViewCopyWith<_ProductAliasView> get copyWith => __$ProductAliasViewCopyWithImpl<_ProductAliasView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductAliasViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductAliasView&&(identical(other.alias, alias) || other.alias == alias)&&(identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt)&&(identical(other.approvedByMembershipId, approvedByMembershipId) || other.approvedByMembershipId == approvedByMembershipId)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,alias,approvedAt,approvedByMembershipId,id);

@override
String toString() {
  return 'ProductAliasView(alias: $alias, approvedAt: $approvedAt, approvedByMembershipId: $approvedByMembershipId, id: $id)';
}


}

/// @nodoc
abstract mixin class _$ProductAliasViewCopyWith<$Res> implements $ProductAliasViewCopyWith<$Res> {
  factory _$ProductAliasViewCopyWith(_ProductAliasView value, $Res Function(_ProductAliasView) _then) = __$ProductAliasViewCopyWithImpl;
@override @useResult
$Res call({
 String? alias, DateTime? approvedAt, String? approvedByMembershipId, String? id
});




}
/// @nodoc
class __$ProductAliasViewCopyWithImpl<$Res>
    implements _$ProductAliasViewCopyWith<$Res> {
  __$ProductAliasViewCopyWithImpl(this._self, this._then);

  final _ProductAliasView _self;
  final $Res Function(_ProductAliasView) _then;

/// Create a copy of ProductAliasView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? alias = freezed,Object? approvedAt = freezed,Object? approvedByMembershipId = freezed,Object? id = freezed,}) {
  return _then(_ProductAliasView(
alias: freezed == alias ? _self.alias : alias // ignore: cast_nullable_to_non_nullable
as String?,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,approvedByMembershipId: freezed == approvedByMembershipId ? _self.approvedByMembershipId : approvedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
