// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_rule_update_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReminderRuleUpdateRequest {

 bool? get active; int? get minAmount; String? get name; List<int>? get offsets; String? get templateId; int? get version;
/// Create a copy of ReminderRuleUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReminderRuleUpdateRequestCopyWith<ReminderRuleUpdateRequest> get copyWith => _$ReminderRuleUpdateRequestCopyWithImpl<ReminderRuleUpdateRequest>(this as ReminderRuleUpdateRequest, _$identity);

  /// Serializes this ReminderRuleUpdateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReminderRuleUpdateRequest&&(identical(other.active, active) || other.active == active)&&(identical(other.minAmount, minAmount) || other.minAmount == minAmount)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.offsets, offsets)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,active,minAmount,name,const DeepCollectionEquality().hash(offsets),templateId,version);

@override
String toString() {
  return 'ReminderRuleUpdateRequest(active: $active, minAmount: $minAmount, name: $name, offsets: $offsets, templateId: $templateId, version: $version)';
}


}

/// @nodoc
abstract mixin class $ReminderRuleUpdateRequestCopyWith<$Res>  {
  factory $ReminderRuleUpdateRequestCopyWith(ReminderRuleUpdateRequest value, $Res Function(ReminderRuleUpdateRequest) _then) = _$ReminderRuleUpdateRequestCopyWithImpl;
@useResult
$Res call({
 bool? active, int? minAmount, String? name, List<int>? offsets, String? templateId, int? version
});




}
/// @nodoc
class _$ReminderRuleUpdateRequestCopyWithImpl<$Res>
    implements $ReminderRuleUpdateRequestCopyWith<$Res> {
  _$ReminderRuleUpdateRequestCopyWithImpl(this._self, this._then);

  final ReminderRuleUpdateRequest _self;
  final $Res Function(ReminderRuleUpdateRequest) _then;

/// Create a copy of ReminderRuleUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = freezed,Object? minAmount = freezed,Object? name = freezed,Object? offsets = freezed,Object? templateId = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,minAmount: freezed == minAmount ? _self.minAmount : minAmount // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,offsets: freezed == offsets ? _self.offsets : offsets // ignore: cast_nullable_to_non_nullable
as List<int>?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReminderRuleUpdateRequest].
extension ReminderRuleUpdateRequestPatterns on ReminderRuleUpdateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReminderRuleUpdateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReminderRuleUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReminderRuleUpdateRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReminderRuleUpdateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReminderRuleUpdateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReminderRuleUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? active,  int? minAmount,  String? name,  List<int>? offsets,  String? templateId,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReminderRuleUpdateRequest() when $default != null:
return $default(_that.active,_that.minAmount,_that.name,_that.offsets,_that.templateId,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? active,  int? minAmount,  String? name,  List<int>? offsets,  String? templateId,  int? version)  $default,) {final _that = this;
switch (_that) {
case _ReminderRuleUpdateRequest():
return $default(_that.active,_that.minAmount,_that.name,_that.offsets,_that.templateId,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? active,  int? minAmount,  String? name,  List<int>? offsets,  String? templateId,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _ReminderRuleUpdateRequest() when $default != null:
return $default(_that.active,_that.minAmount,_that.name,_that.offsets,_that.templateId,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReminderRuleUpdateRequest implements ReminderRuleUpdateRequest {
  const _ReminderRuleUpdateRequest({this.active, this.minAmount, this.name, final  List<int>? offsets, this.templateId, this.version}): _offsets = offsets;
  factory _ReminderRuleUpdateRequest.fromJson(Map<String, dynamic> json) => _$ReminderRuleUpdateRequestFromJson(json);

@override final  bool? active;
@override final  int? minAmount;
@override final  String? name;
 final  List<int>? _offsets;
@override List<int>? get offsets {
  final value = _offsets;
  if (value == null) return null;
  if (_offsets is EqualUnmodifiableListView) return _offsets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? templateId;
@override final  int? version;

/// Create a copy of ReminderRuleUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReminderRuleUpdateRequestCopyWith<_ReminderRuleUpdateRequest> get copyWith => __$ReminderRuleUpdateRequestCopyWithImpl<_ReminderRuleUpdateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReminderRuleUpdateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReminderRuleUpdateRequest&&(identical(other.active, active) || other.active == active)&&(identical(other.minAmount, minAmount) || other.minAmount == minAmount)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._offsets, _offsets)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,active,minAmount,name,const DeepCollectionEquality().hash(_offsets),templateId,version);

@override
String toString() {
  return 'ReminderRuleUpdateRequest(active: $active, minAmount: $minAmount, name: $name, offsets: $offsets, templateId: $templateId, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ReminderRuleUpdateRequestCopyWith<$Res> implements $ReminderRuleUpdateRequestCopyWith<$Res> {
  factory _$ReminderRuleUpdateRequestCopyWith(_ReminderRuleUpdateRequest value, $Res Function(_ReminderRuleUpdateRequest) _then) = __$ReminderRuleUpdateRequestCopyWithImpl;
@override @useResult
$Res call({
 bool? active, int? minAmount, String? name, List<int>? offsets, String? templateId, int? version
});




}
/// @nodoc
class __$ReminderRuleUpdateRequestCopyWithImpl<$Res>
    implements _$ReminderRuleUpdateRequestCopyWith<$Res> {
  __$ReminderRuleUpdateRequestCopyWithImpl(this._self, this._then);

  final _ReminderRuleUpdateRequest _self;
  final $Res Function(_ReminderRuleUpdateRequest) _then;

/// Create a copy of ReminderRuleUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = freezed,Object? minAmount = freezed,Object? name = freezed,Object? offsets = freezed,Object? templateId = freezed,Object? version = freezed,}) {
  return _then(_ReminderRuleUpdateRequest(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,minAmount: freezed == minAmount ? _self.minAmount : minAmount // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,offsets: freezed == offsets ? _self._offsets : offsets // ignore: cast_nullable_to_non_nullable
as List<int>?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
