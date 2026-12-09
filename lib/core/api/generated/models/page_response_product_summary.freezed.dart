// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'page_response_product_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PageResponseProductSummary {

 List<ProductSummary>? get items; int? get page; int? get size; int? get totalElements; int? get totalPages;
/// Create a copy of PageResponseProductSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageResponseProductSummaryCopyWith<PageResponseProductSummary> get copyWith => _$PageResponseProductSummaryCopyWithImpl<PageResponseProductSummary>(this as PageResponseProductSummary, _$identity);

  /// Serializes this PageResponseProductSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageResponseProductSummary&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.page, page) || other.page == page)&&(identical(other.size, size) || other.size == size)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),page,size,totalElements,totalPages);

@override
String toString() {
  return 'PageResponseProductSummary(items: $items, page: $page, size: $size, totalElements: $totalElements, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class $PageResponseProductSummaryCopyWith<$Res>  {
  factory $PageResponseProductSummaryCopyWith(PageResponseProductSummary value, $Res Function(PageResponseProductSummary) _then) = _$PageResponseProductSummaryCopyWithImpl;
@useResult
$Res call({
 List<ProductSummary>? items, int? page, int? size, int? totalElements, int? totalPages
});




}
/// @nodoc
class _$PageResponseProductSummaryCopyWithImpl<$Res>
    implements $PageResponseProductSummaryCopyWith<$Res> {
  _$PageResponseProductSummaryCopyWithImpl(this._self, this._then);

  final PageResponseProductSummary _self;
  final $Res Function(PageResponseProductSummary) _then;

/// Create a copy of PageResponseProductSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? page = freezed,Object? size = freezed,Object? totalElements = freezed,Object? totalPages = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ProductSummary>?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,totalElements: freezed == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int?,totalPages: freezed == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PageResponseProductSummary].
extension PageResponseProductSummaryPatterns on PageResponseProductSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageResponseProductSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageResponseProductSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageResponseProductSummary value)  $default,){
final _that = this;
switch (_that) {
case _PageResponseProductSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageResponseProductSummary value)?  $default,){
final _that = this;
switch (_that) {
case _PageResponseProductSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductSummary>? items,  int? page,  int? size,  int? totalElements,  int? totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageResponseProductSummary() when $default != null:
return $default(_that.items,_that.page,_that.size,_that.totalElements,_that.totalPages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductSummary>? items,  int? page,  int? size,  int? totalElements,  int? totalPages)  $default,) {final _that = this;
switch (_that) {
case _PageResponseProductSummary():
return $default(_that.items,_that.page,_that.size,_that.totalElements,_that.totalPages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductSummary>? items,  int? page,  int? size,  int? totalElements,  int? totalPages)?  $default,) {final _that = this;
switch (_that) {
case _PageResponseProductSummary() when $default != null:
return $default(_that.items,_that.page,_that.size,_that.totalElements,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PageResponseProductSummary implements PageResponseProductSummary {
  const _PageResponseProductSummary({final  List<ProductSummary>? items, this.page, this.size, this.totalElements, this.totalPages}): _items = items;
  factory _PageResponseProductSummary.fromJson(Map<String, dynamic> json) => _$PageResponseProductSummaryFromJson(json);

 final  List<ProductSummary>? _items;
@override List<ProductSummary>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? page;
@override final  int? size;
@override final  int? totalElements;
@override final  int? totalPages;

/// Create a copy of PageResponseProductSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageResponseProductSummaryCopyWith<_PageResponseProductSummary> get copyWith => __$PageResponseProductSummaryCopyWithImpl<_PageResponseProductSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PageResponseProductSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageResponseProductSummary&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.size, size) || other.size == size)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,size,totalElements,totalPages);

@override
String toString() {
  return 'PageResponseProductSummary(items: $items, page: $page, size: $size, totalElements: $totalElements, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$PageResponseProductSummaryCopyWith<$Res> implements $PageResponseProductSummaryCopyWith<$Res> {
  factory _$PageResponseProductSummaryCopyWith(_PageResponseProductSummary value, $Res Function(_PageResponseProductSummary) _then) = __$PageResponseProductSummaryCopyWithImpl;
@override @useResult
$Res call({
 List<ProductSummary>? items, int? page, int? size, int? totalElements, int? totalPages
});




}
/// @nodoc
class __$PageResponseProductSummaryCopyWithImpl<$Res>
    implements _$PageResponseProductSummaryCopyWith<$Res> {
  __$PageResponseProductSummaryCopyWithImpl(this._self, this._then);

  final _PageResponseProductSummary _self;
  final $Res Function(_PageResponseProductSummary) _then;

/// Create a copy of PageResponseProductSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? page = freezed,Object? size = freezed,Object? totalElements = freezed,Object? totalPages = freezed,}) {
  return _then(_PageResponseProductSummary(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ProductSummary>?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,totalElements: freezed == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int?,totalPages: freezed == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
