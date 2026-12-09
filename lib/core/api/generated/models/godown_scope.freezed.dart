// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'godown_scope.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GodownScope {

 bool? get all; List<String>? get godownIds;
/// Create a copy of GodownScope
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GodownScopeCopyWith<GodownScope> get copyWith => _$GodownScopeCopyWithImpl<GodownScope>(this as GodownScope, _$identity);

  /// Serializes this GodownScope to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GodownScope&&(identical(other.all, all) || other.all == all)&&const DeepCollectionEquality().equals(other.godownIds, godownIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,all,const DeepCollectionEquality().hash(godownIds));

@override
String toString() {
  return 'GodownScope(all: $all, godownIds: $godownIds)';
}


}

/// @nodoc
abstract mixin class $GodownScopeCopyWith<$Res>  {
  factory $GodownScopeCopyWith(GodownScope value, $Res Function(GodownScope) _then) = _$GodownScopeCopyWithImpl;
@useResult
$Res call({
 bool? all, List<String>? godownIds
});




}
/// @nodoc
class _$GodownScopeCopyWithImpl<$Res>
    implements $GodownScopeCopyWith<$Res> {
  _$GodownScopeCopyWithImpl(this._self, this._then);

  final GodownScope _self;
  final $Res Function(GodownScope) _then;

/// Create a copy of GodownScope
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? all = freezed,Object? godownIds = freezed,}) {
  return _then(_self.copyWith(
all: freezed == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as bool?,godownIds: freezed == godownIds ? _self.godownIds : godownIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [GodownScope].
extension GodownScopePatterns on GodownScope {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GodownScope value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GodownScope() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GodownScope value)  $default,){
final _that = this;
switch (_that) {
case _GodownScope():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GodownScope value)?  $default,){
final _that = this;
switch (_that) {
case _GodownScope() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? all,  List<String>? godownIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GodownScope() when $default != null:
return $default(_that.all,_that.godownIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? all,  List<String>? godownIds)  $default,) {final _that = this;
switch (_that) {
case _GodownScope():
return $default(_that.all,_that.godownIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? all,  List<String>? godownIds)?  $default,) {final _that = this;
switch (_that) {
case _GodownScope() when $default != null:
return $default(_that.all,_that.godownIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GodownScope implements GodownScope {
  const _GodownScope({this.all, final  List<String>? godownIds}): _godownIds = godownIds;
  factory _GodownScope.fromJson(Map<String, dynamic> json) => _$GodownScopeFromJson(json);

@override final  bool? all;
 final  List<String>? _godownIds;
@override List<String>? get godownIds {
  final value = _godownIds;
  if (value == null) return null;
  if (_godownIds is EqualUnmodifiableListView) return _godownIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of GodownScope
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GodownScopeCopyWith<_GodownScope> get copyWith => __$GodownScopeCopyWithImpl<_GodownScope>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GodownScopeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GodownScope&&(identical(other.all, all) || other.all == all)&&const DeepCollectionEquality().equals(other._godownIds, _godownIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,all,const DeepCollectionEquality().hash(_godownIds));

@override
String toString() {
  return 'GodownScope(all: $all, godownIds: $godownIds)';
}


}

/// @nodoc
abstract mixin class _$GodownScopeCopyWith<$Res> implements $GodownScopeCopyWith<$Res> {
  factory _$GodownScopeCopyWith(_GodownScope value, $Res Function(_GodownScope) _then) = __$GodownScopeCopyWithImpl;
@override @useResult
$Res call({
 bool? all, List<String>? godownIds
});




}
/// @nodoc
class __$GodownScopeCopyWithImpl<$Res>
    implements _$GodownScopeCopyWith<$Res> {
  __$GodownScopeCopyWithImpl(this._self, this._then);

  final _GodownScope _self;
  final $Res Function(_GodownScope) _then;

/// Create a copy of GodownScope
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? all = freezed,Object? godownIds = freezed,}) {
  return _then(_GodownScope(
all: freezed == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as bool?,godownIds: freezed == godownIds ? _self._godownIds : godownIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
