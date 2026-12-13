// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cursor_page_cheque_receipt_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CursorPageChequeReceiptView {

 List<ChequeReceiptView>? get items; String? get nextCursor;
/// Create a copy of CursorPageChequeReceiptView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CursorPageChequeReceiptViewCopyWith<CursorPageChequeReceiptView> get copyWith => _$CursorPageChequeReceiptViewCopyWithImpl<CursorPageChequeReceiptView>(this as CursorPageChequeReceiptView, _$identity);

  /// Serializes this CursorPageChequeReceiptView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CursorPageChequeReceiptView&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),nextCursor);

@override
String toString() {
  return 'CursorPageChequeReceiptView(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class $CursorPageChequeReceiptViewCopyWith<$Res>  {
  factory $CursorPageChequeReceiptViewCopyWith(CursorPageChequeReceiptView value, $Res Function(CursorPageChequeReceiptView) _then) = _$CursorPageChequeReceiptViewCopyWithImpl;
@useResult
$Res call({
 List<ChequeReceiptView>? items, String? nextCursor
});




}
/// @nodoc
class _$CursorPageChequeReceiptViewCopyWithImpl<$Res>
    implements $CursorPageChequeReceiptViewCopyWith<$Res> {
  _$CursorPageChequeReceiptViewCopyWithImpl(this._self, this._then);

  final CursorPageChequeReceiptView _self;
  final $Res Function(CursorPageChequeReceiptView) _then;

/// Create a copy of CursorPageChequeReceiptView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ChequeReceiptView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CursorPageChequeReceiptView].
extension CursorPageChequeReceiptViewPatterns on CursorPageChequeReceiptView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CursorPageChequeReceiptView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CursorPageChequeReceiptView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CursorPageChequeReceiptView value)  $default,){
final _that = this;
switch (_that) {
case _CursorPageChequeReceiptView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CursorPageChequeReceiptView value)?  $default,){
final _that = this;
switch (_that) {
case _CursorPageChequeReceiptView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ChequeReceiptView>? items,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CursorPageChequeReceiptView() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ChequeReceiptView>? items,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _CursorPageChequeReceiptView():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ChequeReceiptView>? items,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _CursorPageChequeReceiptView() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CursorPageChequeReceiptView implements CursorPageChequeReceiptView {
  const _CursorPageChequeReceiptView({final  List<ChequeReceiptView>? items, this.nextCursor}): _items = items;
  factory _CursorPageChequeReceiptView.fromJson(Map<String, dynamic> json) => _$CursorPageChequeReceiptViewFromJson(json);

 final  List<ChequeReceiptView>? _items;
@override List<ChequeReceiptView>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? nextCursor;

/// Create a copy of CursorPageChequeReceiptView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CursorPageChequeReceiptViewCopyWith<_CursorPageChequeReceiptView> get copyWith => __$CursorPageChequeReceiptViewCopyWithImpl<_CursorPageChequeReceiptView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CursorPageChequeReceiptViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CursorPageChequeReceiptView&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor);

@override
String toString() {
  return 'CursorPageChequeReceiptView(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$CursorPageChequeReceiptViewCopyWith<$Res> implements $CursorPageChequeReceiptViewCopyWith<$Res> {
  factory _$CursorPageChequeReceiptViewCopyWith(_CursorPageChequeReceiptView value, $Res Function(_CursorPageChequeReceiptView) _then) = __$CursorPageChequeReceiptViewCopyWithImpl;
@override @useResult
$Res call({
 List<ChequeReceiptView>? items, String? nextCursor
});




}
/// @nodoc
class __$CursorPageChequeReceiptViewCopyWithImpl<$Res>
    implements _$CursorPageChequeReceiptViewCopyWith<$Res> {
  __$CursorPageChequeReceiptViewCopyWithImpl(this._self, this._then);

  final _CursorPageChequeReceiptView _self;
  final $Res Function(_CursorPageChequeReceiptView) _then;

/// Create a copy of CursorPageChequeReceiptView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_CursorPageChequeReceiptView(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ChequeReceiptView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
