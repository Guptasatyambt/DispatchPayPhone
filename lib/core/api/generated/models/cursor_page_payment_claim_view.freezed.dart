// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cursor_page_payment_claim_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CursorPagePaymentClaimView {

 List<PaymentClaimView>? get items; String? get nextCursor;
/// Create a copy of CursorPagePaymentClaimView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CursorPagePaymentClaimViewCopyWith<CursorPagePaymentClaimView> get copyWith => _$CursorPagePaymentClaimViewCopyWithImpl<CursorPagePaymentClaimView>(this as CursorPagePaymentClaimView, _$identity);

  /// Serializes this CursorPagePaymentClaimView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CursorPagePaymentClaimView&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),nextCursor);

@override
String toString() {
  return 'CursorPagePaymentClaimView(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class $CursorPagePaymentClaimViewCopyWith<$Res>  {
  factory $CursorPagePaymentClaimViewCopyWith(CursorPagePaymentClaimView value, $Res Function(CursorPagePaymentClaimView) _then) = _$CursorPagePaymentClaimViewCopyWithImpl;
@useResult
$Res call({
 List<PaymentClaimView>? items, String? nextCursor
});




}
/// @nodoc
class _$CursorPagePaymentClaimViewCopyWithImpl<$Res>
    implements $CursorPagePaymentClaimViewCopyWith<$Res> {
  _$CursorPagePaymentClaimViewCopyWithImpl(this._self, this._then);

  final CursorPagePaymentClaimView _self;
  final $Res Function(CursorPagePaymentClaimView) _then;

/// Create a copy of CursorPagePaymentClaimView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<PaymentClaimView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CursorPagePaymentClaimView].
extension CursorPagePaymentClaimViewPatterns on CursorPagePaymentClaimView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CursorPagePaymentClaimView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CursorPagePaymentClaimView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CursorPagePaymentClaimView value)  $default,){
final _that = this;
switch (_that) {
case _CursorPagePaymentClaimView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CursorPagePaymentClaimView value)?  $default,){
final _that = this;
switch (_that) {
case _CursorPagePaymentClaimView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PaymentClaimView>? items,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CursorPagePaymentClaimView() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PaymentClaimView>? items,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _CursorPagePaymentClaimView():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PaymentClaimView>? items,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _CursorPagePaymentClaimView() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CursorPagePaymentClaimView implements CursorPagePaymentClaimView {
  const _CursorPagePaymentClaimView({final  List<PaymentClaimView>? items, this.nextCursor}): _items = items;
  factory _CursorPagePaymentClaimView.fromJson(Map<String, dynamic> json) => _$CursorPagePaymentClaimViewFromJson(json);

 final  List<PaymentClaimView>? _items;
@override List<PaymentClaimView>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? nextCursor;

/// Create a copy of CursorPagePaymentClaimView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CursorPagePaymentClaimViewCopyWith<_CursorPagePaymentClaimView> get copyWith => __$CursorPagePaymentClaimViewCopyWithImpl<_CursorPagePaymentClaimView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CursorPagePaymentClaimViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CursorPagePaymentClaimView&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor);

@override
String toString() {
  return 'CursorPagePaymentClaimView(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$CursorPagePaymentClaimViewCopyWith<$Res> implements $CursorPagePaymentClaimViewCopyWith<$Res> {
  factory _$CursorPagePaymentClaimViewCopyWith(_CursorPagePaymentClaimView value, $Res Function(_CursorPagePaymentClaimView) _then) = __$CursorPagePaymentClaimViewCopyWithImpl;
@override @useResult
$Res call({
 List<PaymentClaimView>? items, String? nextCursor
});




}
/// @nodoc
class __$CursorPagePaymentClaimViewCopyWithImpl<$Res>
    implements _$CursorPagePaymentClaimViewCopyWith<$Res> {
  __$CursorPagePaymentClaimViewCopyWithImpl(this._self, this._then);

  final _CursorPagePaymentClaimView _self;
  final $Res Function(_CursorPagePaymentClaimView) _then;

/// Create a copy of CursorPagePaymentClaimView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_CursorPagePaymentClaimView(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<PaymentClaimView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
