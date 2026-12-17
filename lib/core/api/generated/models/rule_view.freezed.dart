// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rule_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RuleView {

 bool? get active; DateTime? get createdAt; String? get id; String? get managedByMembershipId;/// paise still owed for a reminder to go out
 int? get minAmount; String? get name;/// days relative to the due date: negative before it, 0 on it, positive after it
 List<int>? get offsets; String? get templateId; DateTime? get updatedAt; int? get version;
/// Create a copy of RuleView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuleViewCopyWith<RuleView> get copyWith => _$RuleViewCopyWithImpl<RuleView>(this as RuleView, _$identity);

  /// Serializes this RuleView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuleView&&(identical(other.active, active) || other.active == active)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.managedByMembershipId, managedByMembershipId) || other.managedByMembershipId == managedByMembershipId)&&(identical(other.minAmount, minAmount) || other.minAmount == minAmount)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.offsets, offsets)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,active,createdAt,id,managedByMembershipId,minAmount,name,const DeepCollectionEquality().hash(offsets),templateId,updatedAt,version);

@override
String toString() {
  return 'RuleView(active: $active, createdAt: $createdAt, id: $id, managedByMembershipId: $managedByMembershipId, minAmount: $minAmount, name: $name, offsets: $offsets, templateId: $templateId, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class $RuleViewCopyWith<$Res>  {
  factory $RuleViewCopyWith(RuleView value, $Res Function(RuleView) _then) = _$RuleViewCopyWithImpl;
@useResult
$Res call({
 bool? active, DateTime? createdAt, String? id, String? managedByMembershipId, int? minAmount, String? name, List<int>? offsets, String? templateId, DateTime? updatedAt, int? version
});




}
/// @nodoc
class _$RuleViewCopyWithImpl<$Res>
    implements $RuleViewCopyWith<$Res> {
  _$RuleViewCopyWithImpl(this._self, this._then);

  final RuleView _self;
  final $Res Function(RuleView) _then;

/// Create a copy of RuleView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = freezed,Object? createdAt = freezed,Object? id = freezed,Object? managedByMembershipId = freezed,Object? minAmount = freezed,Object? name = freezed,Object? offsets = freezed,Object? templateId = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,managedByMembershipId: freezed == managedByMembershipId ? _self.managedByMembershipId : managedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,minAmount: freezed == minAmount ? _self.minAmount : minAmount // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,offsets: freezed == offsets ? _self.offsets : offsets // ignore: cast_nullable_to_non_nullable
as List<int>?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [RuleView].
extension RuleViewPatterns on RuleView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuleView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuleView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuleView value)  $default,){
final _that = this;
switch (_that) {
case _RuleView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuleView value)?  $default,){
final _that = this;
switch (_that) {
case _RuleView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? active,  DateTime? createdAt,  String? id,  String? managedByMembershipId,  int? minAmount,  String? name,  List<int>? offsets,  String? templateId,  DateTime? updatedAt,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuleView() when $default != null:
return $default(_that.active,_that.createdAt,_that.id,_that.managedByMembershipId,_that.minAmount,_that.name,_that.offsets,_that.templateId,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? active,  DateTime? createdAt,  String? id,  String? managedByMembershipId,  int? minAmount,  String? name,  List<int>? offsets,  String? templateId,  DateTime? updatedAt,  int? version)  $default,) {final _that = this;
switch (_that) {
case _RuleView():
return $default(_that.active,_that.createdAt,_that.id,_that.managedByMembershipId,_that.minAmount,_that.name,_that.offsets,_that.templateId,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? active,  DateTime? createdAt,  String? id,  String? managedByMembershipId,  int? minAmount,  String? name,  List<int>? offsets,  String? templateId,  DateTime? updatedAt,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _RuleView() when $default != null:
return $default(_that.active,_that.createdAt,_that.id,_that.managedByMembershipId,_that.minAmount,_that.name,_that.offsets,_that.templateId,_that.updatedAt,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuleView implements RuleView {
  const _RuleView({this.active, this.createdAt, this.id, this.managedByMembershipId, this.minAmount, this.name, final  List<int>? offsets, this.templateId, this.updatedAt, this.version}): _offsets = offsets;
  factory _RuleView.fromJson(Map<String, dynamic> json) => _$RuleViewFromJson(json);

@override final  bool? active;
@override final  DateTime? createdAt;
@override final  String? id;
@override final  String? managedByMembershipId;
/// paise still owed for a reminder to go out
@override final  int? minAmount;
@override final  String? name;
/// days relative to the due date: negative before it, 0 on it, positive after it
 final  List<int>? _offsets;
/// days relative to the due date: negative before it, 0 on it, positive after it
@override List<int>? get offsets {
  final value = _offsets;
  if (value == null) return null;
  if (_offsets is EqualUnmodifiableListView) return _offsets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? templateId;
@override final  DateTime? updatedAt;
@override final  int? version;

/// Create a copy of RuleView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuleViewCopyWith<_RuleView> get copyWith => __$RuleViewCopyWithImpl<_RuleView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuleViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuleView&&(identical(other.active, active) || other.active == active)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.managedByMembershipId, managedByMembershipId) || other.managedByMembershipId == managedByMembershipId)&&(identical(other.minAmount, minAmount) || other.minAmount == minAmount)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._offsets, _offsets)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,active,createdAt,id,managedByMembershipId,minAmount,name,const DeepCollectionEquality().hash(_offsets),templateId,updatedAt,version);

@override
String toString() {
  return 'RuleView(active: $active, createdAt: $createdAt, id: $id, managedByMembershipId: $managedByMembershipId, minAmount: $minAmount, name: $name, offsets: $offsets, templateId: $templateId, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class _$RuleViewCopyWith<$Res> implements $RuleViewCopyWith<$Res> {
  factory _$RuleViewCopyWith(_RuleView value, $Res Function(_RuleView) _then) = __$RuleViewCopyWithImpl;
@override @useResult
$Res call({
 bool? active, DateTime? createdAt, String? id, String? managedByMembershipId, int? minAmount, String? name, List<int>? offsets, String? templateId, DateTime? updatedAt, int? version
});




}
/// @nodoc
class __$RuleViewCopyWithImpl<$Res>
    implements _$RuleViewCopyWith<$Res> {
  __$RuleViewCopyWithImpl(this._self, this._then);

  final _RuleView _self;
  final $Res Function(_RuleView) _then;

/// Create a copy of RuleView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = freezed,Object? createdAt = freezed,Object? id = freezed,Object? managedByMembershipId = freezed,Object? minAmount = freezed,Object? name = freezed,Object? offsets = freezed,Object? templateId = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_RuleView(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,managedByMembershipId: freezed == managedByMembershipId ? _self.managedByMembershipId : managedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,minAmount: freezed == minAmount ? _self.minAmount : minAmount // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,offsets: freezed == offsets ? _self._offsets : offsets // ignore: cast_nullable_to_non_nullable
as List<int>?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
