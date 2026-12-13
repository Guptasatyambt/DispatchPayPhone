// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cursor_page_cash_receipt_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CursorPageCashReceiptView {

 List<CashReceiptView>? get items; String? get nextCursor;
/// Create a copy of CursorPageCashReceiptView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CursorPageCashReceiptViewCopyWith<CursorPageCashReceiptView> get copyWith => _$CursorPageCashReceiptViewCopyWithImpl<CursorPageCashReceiptView>(this as CursorPageCashReceiptView, _$identity);

  /// Serializes this CursorPageCashReceiptView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CursorPageCashReceiptView&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),nextCursor);

@override
String toString() {
  return 'CursorPageCashReceiptView(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class $CursorPageCashReceiptViewCopyWith<$Res>  {
  factory $CursorPageCashReceiptViewCopyWith(CursorPageCashReceiptView value, $Res Function(CursorPageCashReceiptView) _then) = _$CursorPageCashReceiptViewCopyWithImpl;
@useResult
$Res call({
 List<CashReceiptView>? items, String? nextCursor
});




}
/// @nodoc
class _$CursorPageCashReceiptViewCopyWithImpl<$Res>
    implements $CursorPageCashReceiptViewCopyWith<$Res> {
  _$CursorPageCashReceiptViewCopyWithImpl(this._self, this._then);

  final CursorPageCashReceiptView _self;
  final $Res Function(CursorPageCashReceiptView) _then;

/// Create a copy of CursorPageCashReceiptView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CashReceiptView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CursorPageCashReceiptView].
extension CursorPageCashReceiptViewPatterns on CursorPageCashReceiptView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CursorPageCashReceiptView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CursorPageCashReceiptView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CursorPageCashReceiptView value)  $default,){
final _that = this;
switch (_that) {
case _CursorPageCashReceiptView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CursorPageCashReceiptView value)?  $default,){
final _that = this;
switch (_that) {
case _CursorPageCashReceiptView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CashReceiptView>? items,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CursorPageCashReceiptView() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CashReceiptView>? items,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _CursorPageCashReceiptView():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CashReceiptView>? items,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _CursorPageCashReceiptView() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CursorPageCashReceiptView implements CursorPageCashReceiptView {
  const _CursorPageCashReceiptView({final  List<CashReceiptView>? items, this.nextCursor}): _items = items;
  factory _CursorPageCashReceiptView.fromJson(Map<String, dynamic> json) => _$CursorPageCashReceiptViewFromJson(json);

 final  List<CashReceiptView>? _items;
@override List<CashReceiptView>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? nextCursor;

/// Create a copy of CursorPageCashReceiptView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CursorPageCashReceiptViewCopyWith<_CursorPageCashReceiptView> get copyWith => __$CursorPageCashReceiptViewCopyWithImpl<_CursorPageCashReceiptView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CursorPageCashReceiptViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CursorPageCashReceiptView&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor);

@override
String toString() {
  return 'CursorPageCashReceiptView(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$CursorPageCashReceiptViewCopyWith<$Res> implements $CursorPageCashReceiptViewCopyWith<$Res> {
  factory _$CursorPageCashReceiptViewCopyWith(_CursorPageCashReceiptView value, $Res Function(_CursorPageCashReceiptView) _then) = __$CursorPageCashReceiptViewCopyWithImpl;
@override @useResult
$Res call({
 List<CashReceiptView>? items, String? nextCursor
});




}
/// @nodoc
class __$CursorPageCashReceiptViewCopyWithImpl<$Res>
    implements _$CursorPageCashReceiptViewCopyWith<$Res> {
  __$CursorPageCashReceiptViewCopyWithImpl(this._self, this._then);

  final _CursorPageCashReceiptView _self;
  final $Res Function(_CursorPageCashReceiptView) _then;

/// Create a copy of CursorPageCashReceiptView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_CursorPageCashReceiptView(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CashReceiptView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
