// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cursor_page_payment_item_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CursorPagePaymentItemView {

 List<PaymentItemView>? get items; String? get nextCursor;
/// Create a copy of CursorPagePaymentItemView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CursorPagePaymentItemViewCopyWith<CursorPagePaymentItemView> get copyWith => _$CursorPagePaymentItemViewCopyWithImpl<CursorPagePaymentItemView>(this as CursorPagePaymentItemView, _$identity);

  /// Serializes this CursorPagePaymentItemView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CursorPagePaymentItemView&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),nextCursor);

@override
String toString() {
  return 'CursorPagePaymentItemView(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class $CursorPagePaymentItemViewCopyWith<$Res>  {
  factory $CursorPagePaymentItemViewCopyWith(CursorPagePaymentItemView value, $Res Function(CursorPagePaymentItemView) _then) = _$CursorPagePaymentItemViewCopyWithImpl;
@useResult
$Res call({
 List<PaymentItemView>? items, String? nextCursor
});




}
/// @nodoc
class _$CursorPagePaymentItemViewCopyWithImpl<$Res>
    implements $CursorPagePaymentItemViewCopyWith<$Res> {
  _$CursorPagePaymentItemViewCopyWithImpl(this._self, this._then);

  final CursorPagePaymentItemView _self;
  final $Res Function(CursorPagePaymentItemView) _then;

/// Create a copy of CursorPagePaymentItemView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<PaymentItemView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CursorPagePaymentItemView].
extension CursorPagePaymentItemViewPatterns on CursorPagePaymentItemView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CursorPagePaymentItemView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CursorPagePaymentItemView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CursorPagePaymentItemView value)  $default,){
final _that = this;
switch (_that) {
case _CursorPagePaymentItemView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CursorPagePaymentItemView value)?  $default,){
final _that = this;
switch (_that) {
case _CursorPagePaymentItemView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PaymentItemView>? items,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CursorPagePaymentItemView() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PaymentItemView>? items,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _CursorPagePaymentItemView():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PaymentItemView>? items,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _CursorPagePaymentItemView() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CursorPagePaymentItemView implements CursorPagePaymentItemView {
  const _CursorPagePaymentItemView({final  List<PaymentItemView>? items, this.nextCursor}): _items = items;
  factory _CursorPagePaymentItemView.fromJson(Map<String, dynamic> json) => _$CursorPagePaymentItemViewFromJson(json);

 final  List<PaymentItemView>? _items;
@override List<PaymentItemView>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? nextCursor;

/// Create a copy of CursorPagePaymentItemView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CursorPagePaymentItemViewCopyWith<_CursorPagePaymentItemView> get copyWith => __$CursorPagePaymentItemViewCopyWithImpl<_CursorPagePaymentItemView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CursorPagePaymentItemViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CursorPagePaymentItemView&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor);

@override
String toString() {
  return 'CursorPagePaymentItemView(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$CursorPagePaymentItemViewCopyWith<$Res> implements $CursorPagePaymentItemViewCopyWith<$Res> {
  factory _$CursorPagePaymentItemViewCopyWith(_CursorPagePaymentItemView value, $Res Function(_CursorPagePaymentItemView) _then) = __$CursorPagePaymentItemViewCopyWithImpl;
@override @useResult
$Res call({
 List<PaymentItemView>? items, String? nextCursor
});




}
/// @nodoc
class __$CursorPagePaymentItemViewCopyWithImpl<$Res>
    implements _$CursorPagePaymentItemViewCopyWith<$Res> {
  __$CursorPagePaymentItemViewCopyWithImpl(this._self, this._then);

  final _CursorPagePaymentItemView _self;
  final $Res Function(_CursorPagePaymentItemView) _then;

/// Create a copy of CursorPagePaymentItemView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_CursorPagePaymentItemView(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<PaymentItemView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
