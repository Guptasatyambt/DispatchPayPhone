// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_rule_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReminderRuleRequest {

 bool? get active;/// paise still owed for a reminder to go out; 1 when omitted
 int? get minAmount; String? get name;/// days relative to the due date, e.g. <code>[-3, 0, 7, 15, 30]</code>
 List<int>? get offsets;/// the SMS provider's (DLT-registered) template; variables <code>customer</code>,.
///                    <code>amount</code>, <code>invoice</code>, <code>dueDate</code>, <code>business</code>.
 String? get templateId;
/// Create a copy of ReminderRuleRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReminderRuleRequestCopyWith<ReminderRuleRequest> get copyWith => _$ReminderRuleRequestCopyWithImpl<ReminderRuleRequest>(this as ReminderRuleRequest, _$identity);

  /// Serializes this ReminderRuleRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReminderRuleRequest&&(identical(other.active, active) || other.active == active)&&(identical(other.minAmount, minAmount) || other.minAmount == minAmount)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.offsets, offsets)&&(identical(other.templateId, templateId) || other.templateId == templateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,active,minAmount,name,const DeepCollectionEquality().hash(offsets),templateId);

@override
String toString() {
  return 'ReminderRuleRequest(active: $active, minAmount: $minAmount, name: $name, offsets: $offsets, templateId: $templateId)';
}


}

/// @nodoc
abstract mixin class $ReminderRuleRequestCopyWith<$Res>  {
  factory $ReminderRuleRequestCopyWith(ReminderRuleRequest value, $Res Function(ReminderRuleRequest) _then) = _$ReminderRuleRequestCopyWithImpl;
@useResult
$Res call({
 bool? active, int? minAmount, String? name, List<int>? offsets, String? templateId
});




}
/// @nodoc
class _$ReminderRuleRequestCopyWithImpl<$Res>
    implements $ReminderRuleRequestCopyWith<$Res> {
  _$ReminderRuleRequestCopyWithImpl(this._self, this._then);

  final ReminderRuleRequest _self;
  final $Res Function(ReminderRuleRequest) _then;

/// Create a copy of ReminderRuleRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = freezed,Object? minAmount = freezed,Object? name = freezed,Object? offsets = freezed,Object? templateId = freezed,}) {
  return _then(_self.copyWith(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,minAmount: freezed == minAmount ? _self.minAmount : minAmount // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,offsets: freezed == offsets ? _self.offsets : offsets // ignore: cast_nullable_to_non_nullable
as List<int>?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReminderRuleRequest].
extension ReminderRuleRequestPatterns on ReminderRuleRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReminderRuleRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReminderRuleRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReminderRuleRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReminderRuleRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReminderRuleRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReminderRuleRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? active,  int? minAmount,  String? name,  List<int>? offsets,  String? templateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReminderRuleRequest() when $default != null:
return $default(_that.active,_that.minAmount,_that.name,_that.offsets,_that.templateId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? active,  int? minAmount,  String? name,  List<int>? offsets,  String? templateId)  $default,) {final _that = this;
switch (_that) {
case _ReminderRuleRequest():
return $default(_that.active,_that.minAmount,_that.name,_that.offsets,_that.templateId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? active,  int? minAmount,  String? name,  List<int>? offsets,  String? templateId)?  $default,) {final _that = this;
switch (_that) {
case _ReminderRuleRequest() when $default != null:
return $default(_that.active,_that.minAmount,_that.name,_that.offsets,_that.templateId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReminderRuleRequest implements ReminderRuleRequest {
  const _ReminderRuleRequest({this.active, this.minAmount, this.name, final  List<int>? offsets, this.templateId}): _offsets = offsets;
  factory _ReminderRuleRequest.fromJson(Map<String, dynamic> json) => _$ReminderRuleRequestFromJson(json);

@override final  bool? active;
/// paise still owed for a reminder to go out; 1 when omitted
@override final  int? minAmount;
@override final  String? name;
/// days relative to the due date, e.g. <code>[-3, 0, 7, 15, 30]</code>
 final  List<int>? _offsets;
/// days relative to the due date, e.g. <code>[-3, 0, 7, 15, 30]</code>
@override List<int>? get offsets {
  final value = _offsets;
  if (value == null) return null;
  if (_offsets is EqualUnmodifiableListView) return _offsets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// the SMS provider's (DLT-registered) template; variables <code>customer</code>,.
///                    <code>amount</code>, <code>invoice</code>, <code>dueDate</code>, <code>business</code>.
@override final  String? templateId;

/// Create a copy of ReminderRuleRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReminderRuleRequestCopyWith<_ReminderRuleRequest> get copyWith => __$ReminderRuleRequestCopyWithImpl<_ReminderRuleRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReminderRuleRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReminderRuleRequest&&(identical(other.active, active) || other.active == active)&&(identical(other.minAmount, minAmount) || other.minAmount == minAmount)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._offsets, _offsets)&&(identical(other.templateId, templateId) || other.templateId == templateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,active,minAmount,name,const DeepCollectionEquality().hash(_offsets),templateId);

@override
String toString() {
  return 'ReminderRuleRequest(active: $active, minAmount: $minAmount, name: $name, offsets: $offsets, templateId: $templateId)';
}


}

/// @nodoc
abstract mixin class _$ReminderRuleRequestCopyWith<$Res> implements $ReminderRuleRequestCopyWith<$Res> {
  factory _$ReminderRuleRequestCopyWith(_ReminderRuleRequest value, $Res Function(_ReminderRuleRequest) _then) = __$ReminderRuleRequestCopyWithImpl;
@override @useResult
$Res call({
 bool? active, int? minAmount, String? name, List<int>? offsets, String? templateId
});




}
/// @nodoc
class __$ReminderRuleRequestCopyWithImpl<$Res>
    implements _$ReminderRuleRequestCopyWith<$Res> {
  __$ReminderRuleRequestCopyWithImpl(this._self, this._then);

  final _ReminderRuleRequest _self;
  final $Res Function(_ReminderRuleRequest) _then;

/// Create a copy of ReminderRuleRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = freezed,Object? minAmount = freezed,Object? name = freezed,Object? offsets = freezed,Object? templateId = freezed,}) {
  return _then(_ReminderRuleRequest(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,minAmount: freezed == minAmount ? _self.minAmount : minAmount // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,offsets: freezed == offsets ? _self._offsets : offsets // ignore: cast_nullable_to_non_nullable
as List<int>?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
