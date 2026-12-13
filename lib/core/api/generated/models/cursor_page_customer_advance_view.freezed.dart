// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cursor_page_customer_advance_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CursorPageCustomerAdvanceView {

 List<CustomerAdvanceView>? get items; String? get nextCursor;
/// Create a copy of CursorPageCustomerAdvanceView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CursorPageCustomerAdvanceViewCopyWith<CursorPageCustomerAdvanceView> get copyWith => _$CursorPageCustomerAdvanceViewCopyWithImpl<CursorPageCustomerAdvanceView>(this as CursorPageCustomerAdvanceView, _$identity);

  /// Serializes this CursorPageCustomerAdvanceView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CursorPageCustomerAdvanceView&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),nextCursor);

@override
String toString() {
  return 'CursorPageCustomerAdvanceView(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class $CursorPageCustomerAdvanceViewCopyWith<$Res>  {
  factory $CursorPageCustomerAdvanceViewCopyWith(CursorPageCustomerAdvanceView value, $Res Function(CursorPageCustomerAdvanceView) _then) = _$CursorPageCustomerAdvanceViewCopyWithImpl;
@useResult
$Res call({
 List<CustomerAdvanceView>? items, String? nextCursor
});




}
/// @nodoc
class _$CursorPageCustomerAdvanceViewCopyWithImpl<$Res>
    implements $CursorPageCustomerAdvanceViewCopyWith<$Res> {
  _$CursorPageCustomerAdvanceViewCopyWithImpl(this._self, this._then);

  final CursorPageCustomerAdvanceView _self;
  final $Res Function(CursorPageCustomerAdvanceView) _then;

/// Create a copy of CursorPageCustomerAdvanceView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CustomerAdvanceView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CursorPageCustomerAdvanceView].
extension CursorPageCustomerAdvanceViewPatterns on CursorPageCustomerAdvanceView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CursorPageCustomerAdvanceView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CursorPageCustomerAdvanceView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CursorPageCustomerAdvanceView value)  $default,){
final _that = this;
switch (_that) {
case _CursorPageCustomerAdvanceView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CursorPageCustomerAdvanceView value)?  $default,){
final _that = this;
switch (_that) {
case _CursorPageCustomerAdvanceView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CustomerAdvanceView>? items,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CursorPageCustomerAdvanceView() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CustomerAdvanceView>? items,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _CursorPageCustomerAdvanceView():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CustomerAdvanceView>? items,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _CursorPageCustomerAdvanceView() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CursorPageCustomerAdvanceView implements CursorPageCustomerAdvanceView {
  const _CursorPageCustomerAdvanceView({final  List<CustomerAdvanceView>? items, this.nextCursor}): _items = items;
  factory _CursorPageCustomerAdvanceView.fromJson(Map<String, dynamic> json) => _$CursorPageCustomerAdvanceViewFromJson(json);

 final  List<CustomerAdvanceView>? _items;
@override List<CustomerAdvanceView>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? nextCursor;

/// Create a copy of CursorPageCustomerAdvanceView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CursorPageCustomerAdvanceViewCopyWith<_CursorPageCustomerAdvanceView> get copyWith => __$CursorPageCustomerAdvanceViewCopyWithImpl<_CursorPageCustomerAdvanceView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CursorPageCustomerAdvanceViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CursorPageCustomerAdvanceView&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor);

@override
String toString() {
  return 'CursorPageCustomerAdvanceView(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$CursorPageCustomerAdvanceViewCopyWith<$Res> implements $CursorPageCustomerAdvanceViewCopyWith<$Res> {
  factory _$CursorPageCustomerAdvanceViewCopyWith(_CursorPageCustomerAdvanceView value, $Res Function(_CursorPageCustomerAdvanceView) _then) = __$CursorPageCustomerAdvanceViewCopyWithImpl;
@override @useResult
$Res call({
 List<CustomerAdvanceView>? items, String? nextCursor
});




}
/// @nodoc
class __$CursorPageCustomerAdvanceViewCopyWithImpl<$Res>
    implements _$CursorPageCustomerAdvanceViewCopyWith<$Res> {
  __$CursorPageCustomerAdvanceViewCopyWithImpl(this._self, this._then);

  final _CursorPageCustomerAdvanceView _self;
  final $Res Function(_CursorPageCustomerAdvanceView) _then;

/// Create a copy of CursorPageCustomerAdvanceView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_CursorPageCustomerAdvanceView(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CustomerAdvanceView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
