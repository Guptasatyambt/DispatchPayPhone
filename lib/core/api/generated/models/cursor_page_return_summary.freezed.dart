// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cursor_page_return_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CursorPageReturnSummary {

 List<ReturnSummary>? get items; String? get nextCursor;
/// Create a copy of CursorPageReturnSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CursorPageReturnSummaryCopyWith<CursorPageReturnSummary> get copyWith => _$CursorPageReturnSummaryCopyWithImpl<CursorPageReturnSummary>(this as CursorPageReturnSummary, _$identity);

  /// Serializes this CursorPageReturnSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CursorPageReturnSummary&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),nextCursor);

@override
String toString() {
  return 'CursorPageReturnSummary(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class $CursorPageReturnSummaryCopyWith<$Res>  {
  factory $CursorPageReturnSummaryCopyWith(CursorPageReturnSummary value, $Res Function(CursorPageReturnSummary) _then) = _$CursorPageReturnSummaryCopyWithImpl;
@useResult
$Res call({
 List<ReturnSummary>? items, String? nextCursor
});




}
/// @nodoc
class _$CursorPageReturnSummaryCopyWithImpl<$Res>
    implements $CursorPageReturnSummaryCopyWith<$Res> {
  _$CursorPageReturnSummaryCopyWithImpl(this._self, this._then);

  final CursorPageReturnSummary _self;
  final $Res Function(CursorPageReturnSummary) _then;

/// Create a copy of CursorPageReturnSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ReturnSummary>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CursorPageReturnSummary].
extension CursorPageReturnSummaryPatterns on CursorPageReturnSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CursorPageReturnSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CursorPageReturnSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CursorPageReturnSummary value)  $default,){
final _that = this;
switch (_that) {
case _CursorPageReturnSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CursorPageReturnSummary value)?  $default,){
final _that = this;
switch (_that) {
case _CursorPageReturnSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ReturnSummary>? items,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CursorPageReturnSummary() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ReturnSummary>? items,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _CursorPageReturnSummary():
return $default(_that.items,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ReturnSummary>? items,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _CursorPageReturnSummary() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CursorPageReturnSummary implements CursorPageReturnSummary {
  const _CursorPageReturnSummary({final  List<ReturnSummary>? items, this.nextCursor}): _items = items;
  factory _CursorPageReturnSummary.fromJson(Map<String, dynamic> json) => _$CursorPageReturnSummaryFromJson(json);

 final  List<ReturnSummary>? _items;
@override List<ReturnSummary>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? nextCursor;

/// Create a copy of CursorPageReturnSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CursorPageReturnSummaryCopyWith<_CursorPageReturnSummary> get copyWith => __$CursorPageReturnSummaryCopyWithImpl<_CursorPageReturnSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CursorPageReturnSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CursorPageReturnSummary&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor);

@override
String toString() {
  return 'CursorPageReturnSummary(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$CursorPageReturnSummaryCopyWith<$Res> implements $CursorPageReturnSummaryCopyWith<$Res> {
  factory _$CursorPageReturnSummaryCopyWith(_CursorPageReturnSummary value, $Res Function(_CursorPageReturnSummary) _then) = __$CursorPageReturnSummaryCopyWithImpl;
@override @useResult
$Res call({
 List<ReturnSummary>? items, String? nextCursor
});




}
/// @nodoc
class __$CursorPageReturnSummaryCopyWithImpl<$Res>
    implements _$CursorPageReturnSummaryCopyWith<$Res> {
  __$CursorPageReturnSummaryCopyWithImpl(this._self, this._then);

  final _CursorPageReturnSummary _self;
  final $Res Function(_CursorPageReturnSummary) _then;

/// Create a copy of CursorPageReturnSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_CursorPageReturnSummary(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ReturnSummary>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
