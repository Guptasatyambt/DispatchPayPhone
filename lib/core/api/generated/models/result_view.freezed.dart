// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'result_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResultView {

 String? get id; String? get type;
/// Create a copy of ResultView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResultViewCopyWith<ResultView> get copyWith => _$ResultViewCopyWithImpl<ResultView>(this as ResultView, _$identity);

  /// Serializes this ResultView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultView&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type);

@override
String toString() {
  return 'ResultView(id: $id, type: $type)';
}


}

/// @nodoc
abstract mixin class $ResultViewCopyWith<$Res>  {
  factory $ResultViewCopyWith(ResultView value, $Res Function(ResultView) _then) = _$ResultViewCopyWithImpl;
@useResult
$Res call({
 String? id, String? type
});




}
/// @nodoc
class _$ResultViewCopyWithImpl<$Res>
    implements $ResultViewCopyWith<$Res> {
  _$ResultViewCopyWithImpl(this._self, this._then);

  final ResultView _self;
  final $Res Function(ResultView) _then;

/// Create a copy of ResultView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ResultView].
extension ResultViewPatterns on ResultView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResultView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResultView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResultView value)  $default,){
final _that = this;
switch (_that) {
case _ResultView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResultView value)?  $default,){
final _that = this;
switch (_that) {
case _ResultView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResultView() when $default != null:
return $default(_that.id,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? type)  $default,) {final _that = this;
switch (_that) {
case _ResultView():
return $default(_that.id,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _ResultView() when $default != null:
return $default(_that.id,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResultView implements ResultView {
  const _ResultView({this.id, this.type});
  factory _ResultView.fromJson(Map<String, dynamic> json) => _$ResultViewFromJson(json);

@override final  String? id;
@override final  String? type;

/// Create a copy of ResultView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResultViewCopyWith<_ResultView> get copyWith => __$ResultViewCopyWithImpl<_ResultView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResultViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResultView&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type);

@override
String toString() {
  return 'ResultView(id: $id, type: $type)';
}


}

/// @nodoc
abstract mixin class _$ResultViewCopyWith<$Res> implements $ResultViewCopyWith<$Res> {
  factory _$ResultViewCopyWith(_ResultView value, $Res Function(_ResultView) _then) = __$ResultViewCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? type
});




}
/// @nodoc
class __$ResultViewCopyWithImpl<$Res>
    implements _$ResultViewCopyWith<$Res> {
  __$ResultViewCopyWithImpl(this._self, this._then);

  final _ResultView _self;
  final $Res Function(_ResultView) _then;

/// Create a copy of ResultView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? type = freezed,}) {
  return _then(_ResultView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
