// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_change.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuditChange {

 dynamic get after; dynamic get before;
/// Create a copy of AuditChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditChangeCopyWith<AuditChange> get copyWith => _$AuditChangeCopyWithImpl<AuditChange>(this as AuditChange, _$identity);

  /// Serializes this AuditChange to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditChange&&const DeepCollectionEquality().equals(other.after, after)&&const DeepCollectionEquality().equals(other.before, before));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(after),const DeepCollectionEquality().hash(before));

@override
String toString() {
  return 'AuditChange(after: $after, before: $before)';
}


}

/// @nodoc
abstract mixin class $AuditChangeCopyWith<$Res>  {
  factory $AuditChangeCopyWith(AuditChange value, $Res Function(AuditChange) _then) = _$AuditChangeCopyWithImpl;
@useResult
$Res call({
 dynamic after, dynamic before
});




}
/// @nodoc
class _$AuditChangeCopyWithImpl<$Res>
    implements $AuditChangeCopyWith<$Res> {
  _$AuditChangeCopyWithImpl(this._self, this._then);

  final AuditChange _self;
  final $Res Function(AuditChange) _then;

/// Create a copy of AuditChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? after = freezed,Object? before = freezed,}) {
  return _then(_self.copyWith(
after: freezed == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as dynamic,before: freezed == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditChange].
extension AuditChangePatterns on AuditChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditChange value)  $default,){
final _that = this;
switch (_that) {
case _AuditChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditChange value)?  $default,){
final _that = this;
switch (_that) {
case _AuditChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( dynamic after,  dynamic before)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditChange() when $default != null:
return $default(_that.after,_that.before);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( dynamic after,  dynamic before)  $default,) {final _that = this;
switch (_that) {
case _AuditChange():
return $default(_that.after,_that.before);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( dynamic after,  dynamic before)?  $default,) {final _that = this;
switch (_that) {
case _AuditChange() when $default != null:
return $default(_that.after,_that.before);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditChange implements AuditChange {
  const _AuditChange({this.after, this.before});
  factory _AuditChange.fromJson(Map<String, dynamic> json) => _$AuditChangeFromJson(json);

@override final  dynamic after;
@override final  dynamic before;

/// Create a copy of AuditChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditChangeCopyWith<_AuditChange> get copyWith => __$AuditChangeCopyWithImpl<_AuditChange>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditChangeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditChange&&const DeepCollectionEquality().equals(other.after, after)&&const DeepCollectionEquality().equals(other.before, before));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(after),const DeepCollectionEquality().hash(before));

@override
String toString() {
  return 'AuditChange(after: $after, before: $before)';
}


}

/// @nodoc
abstract mixin class _$AuditChangeCopyWith<$Res> implements $AuditChangeCopyWith<$Res> {
  factory _$AuditChangeCopyWith(_AuditChange value, $Res Function(_AuditChange) _then) = __$AuditChangeCopyWithImpl;
@override @useResult
$Res call({
 dynamic after, dynamic before
});




}
/// @nodoc
class __$AuditChangeCopyWithImpl<$Res>
    implements _$AuditChangeCopyWith<$Res> {
  __$AuditChangeCopyWithImpl(this._self, this._then);

  final _AuditChange _self;
  final $Res Function(_AuditChange) _then;

/// Create a copy of AuditChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? after = freezed,Object? before = freezed,}) {
  return _then(_AuditChange(
after: freezed == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as dynamic,before: freezed == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
