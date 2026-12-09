// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispatch_link_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DispatchLinkView {

 String? get dispatchId; String? get dispatchNumber; DateTime? get linkedAt; String? get linkedByMembershipId;
/// Create a copy of DispatchLinkView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatchLinkViewCopyWith<DispatchLinkView> get copyWith => _$DispatchLinkViewCopyWithImpl<DispatchLinkView>(this as DispatchLinkView, _$identity);

  /// Serializes this DispatchLinkView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatchLinkView&&(identical(other.dispatchId, dispatchId) || other.dispatchId == dispatchId)&&(identical(other.dispatchNumber, dispatchNumber) || other.dispatchNumber == dispatchNumber)&&(identical(other.linkedAt, linkedAt) || other.linkedAt == linkedAt)&&(identical(other.linkedByMembershipId, linkedByMembershipId) || other.linkedByMembershipId == linkedByMembershipId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dispatchId,dispatchNumber,linkedAt,linkedByMembershipId);

@override
String toString() {
  return 'DispatchLinkView(dispatchId: $dispatchId, dispatchNumber: $dispatchNumber, linkedAt: $linkedAt, linkedByMembershipId: $linkedByMembershipId)';
}


}

/// @nodoc
abstract mixin class $DispatchLinkViewCopyWith<$Res>  {
  factory $DispatchLinkViewCopyWith(DispatchLinkView value, $Res Function(DispatchLinkView) _then) = _$DispatchLinkViewCopyWithImpl;
@useResult
$Res call({
 String? dispatchId, String? dispatchNumber, DateTime? linkedAt, String? linkedByMembershipId
});




}
/// @nodoc
class _$DispatchLinkViewCopyWithImpl<$Res>
    implements $DispatchLinkViewCopyWith<$Res> {
  _$DispatchLinkViewCopyWithImpl(this._self, this._then);

  final DispatchLinkView _self;
  final $Res Function(DispatchLinkView) _then;

/// Create a copy of DispatchLinkView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dispatchId = freezed,Object? dispatchNumber = freezed,Object? linkedAt = freezed,Object? linkedByMembershipId = freezed,}) {
  return _then(_self.copyWith(
dispatchId: freezed == dispatchId ? _self.dispatchId : dispatchId // ignore: cast_nullable_to_non_nullable
as String?,dispatchNumber: freezed == dispatchNumber ? _self.dispatchNumber : dispatchNumber // ignore: cast_nullable_to_non_nullable
as String?,linkedAt: freezed == linkedAt ? _self.linkedAt : linkedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,linkedByMembershipId: freezed == linkedByMembershipId ? _self.linkedByMembershipId : linkedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DispatchLinkView].
extension DispatchLinkViewPatterns on DispatchLinkView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatchLinkView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatchLinkView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatchLinkView value)  $default,){
final _that = this;
switch (_that) {
case _DispatchLinkView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatchLinkView value)?  $default,){
final _that = this;
switch (_that) {
case _DispatchLinkView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? dispatchId,  String? dispatchNumber,  DateTime? linkedAt,  String? linkedByMembershipId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatchLinkView() when $default != null:
return $default(_that.dispatchId,_that.dispatchNumber,_that.linkedAt,_that.linkedByMembershipId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? dispatchId,  String? dispatchNumber,  DateTime? linkedAt,  String? linkedByMembershipId)  $default,) {final _that = this;
switch (_that) {
case _DispatchLinkView():
return $default(_that.dispatchId,_that.dispatchNumber,_that.linkedAt,_that.linkedByMembershipId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? dispatchId,  String? dispatchNumber,  DateTime? linkedAt,  String? linkedByMembershipId)?  $default,) {final _that = this;
switch (_that) {
case _DispatchLinkView() when $default != null:
return $default(_that.dispatchId,_that.dispatchNumber,_that.linkedAt,_that.linkedByMembershipId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatchLinkView implements DispatchLinkView {
  const _DispatchLinkView({this.dispatchId, this.dispatchNumber, this.linkedAt, this.linkedByMembershipId});
  factory _DispatchLinkView.fromJson(Map<String, dynamic> json) => _$DispatchLinkViewFromJson(json);

@override final  String? dispatchId;
@override final  String? dispatchNumber;
@override final  DateTime? linkedAt;
@override final  String? linkedByMembershipId;

/// Create a copy of DispatchLinkView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatchLinkViewCopyWith<_DispatchLinkView> get copyWith => __$DispatchLinkViewCopyWithImpl<_DispatchLinkView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatchLinkViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatchLinkView&&(identical(other.dispatchId, dispatchId) || other.dispatchId == dispatchId)&&(identical(other.dispatchNumber, dispatchNumber) || other.dispatchNumber == dispatchNumber)&&(identical(other.linkedAt, linkedAt) || other.linkedAt == linkedAt)&&(identical(other.linkedByMembershipId, linkedByMembershipId) || other.linkedByMembershipId == linkedByMembershipId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dispatchId,dispatchNumber,linkedAt,linkedByMembershipId);

@override
String toString() {
  return 'DispatchLinkView(dispatchId: $dispatchId, dispatchNumber: $dispatchNumber, linkedAt: $linkedAt, linkedByMembershipId: $linkedByMembershipId)';
}


}

/// @nodoc
abstract mixin class _$DispatchLinkViewCopyWith<$Res> implements $DispatchLinkViewCopyWith<$Res> {
  factory _$DispatchLinkViewCopyWith(_DispatchLinkView value, $Res Function(_DispatchLinkView) _then) = __$DispatchLinkViewCopyWithImpl;
@override @useResult
$Res call({
 String? dispatchId, String? dispatchNumber, DateTime? linkedAt, String? linkedByMembershipId
});




}
/// @nodoc
class __$DispatchLinkViewCopyWithImpl<$Res>
    implements _$DispatchLinkViewCopyWith<$Res> {
  __$DispatchLinkViewCopyWithImpl(this._self, this._then);

  final _DispatchLinkView _self;
  final $Res Function(_DispatchLinkView) _then;

/// Create a copy of DispatchLinkView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dispatchId = freezed,Object? dispatchNumber = freezed,Object? linkedAt = freezed,Object? linkedByMembershipId = freezed,}) {
  return _then(_DispatchLinkView(
dispatchId: freezed == dispatchId ? _self.dispatchId : dispatchId // ignore: cast_nullable_to_non_nullable
as String?,dispatchNumber: freezed == dispatchNumber ? _self.dispatchNumber : dispatchNumber // ignore: cast_nullable_to_non_nullable
as String?,linkedAt: freezed == linkedAt ? _self.linkedAt : linkedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,linkedByMembershipId: freezed == linkedByMembershipId ? _self.linkedByMembershipId : linkedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
