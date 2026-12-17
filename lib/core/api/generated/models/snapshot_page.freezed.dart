// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'snapshot_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SnapshotPage {

/// when done, the cursor of <code>GET /v1/sync/changes</code>: it picks up every.
///                       change since the snapshot started.
 String? get changesCursor; bool? get done; List<SyncChange>? get items;/// pass back as <code>cursor</code> for the next page; <code>null</code> once done
 String? get nextCursor;
/// Create a copy of SnapshotPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SnapshotPageCopyWith<SnapshotPage> get copyWith => _$SnapshotPageCopyWithImpl<SnapshotPage>(this as SnapshotPage, _$identity);

  /// Serializes this SnapshotPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SnapshotPage&&(identical(other.changesCursor, changesCursor) || other.changesCursor == changesCursor)&&(identical(other.done, done) || other.done == done)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,changesCursor,done,const DeepCollectionEquality().hash(items),nextCursor);

@override
String toString() {
  return 'SnapshotPage(changesCursor: $changesCursor, done: $done, items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class $SnapshotPageCopyWith<$Res>  {
  factory $SnapshotPageCopyWith(SnapshotPage value, $Res Function(SnapshotPage) _then) = _$SnapshotPageCopyWithImpl;
@useResult
$Res call({
 String? changesCursor, bool? done, List<SyncChange>? items, String? nextCursor
});




}
/// @nodoc
class _$SnapshotPageCopyWithImpl<$Res>
    implements $SnapshotPageCopyWith<$Res> {
  _$SnapshotPageCopyWithImpl(this._self, this._then);

  final SnapshotPage _self;
  final $Res Function(SnapshotPage) _then;

/// Create a copy of SnapshotPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? changesCursor = freezed,Object? done = freezed,Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_self.copyWith(
changesCursor: freezed == changesCursor ? _self.changesCursor : changesCursor // ignore: cast_nullable_to_non_nullable
as String?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool?,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SyncChange>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SnapshotPage].
extension SnapshotPagePatterns on SnapshotPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SnapshotPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SnapshotPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SnapshotPage value)  $default,){
final _that = this;
switch (_that) {
case _SnapshotPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SnapshotPage value)?  $default,){
final _that = this;
switch (_that) {
case _SnapshotPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? changesCursor,  bool? done,  List<SyncChange>? items,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SnapshotPage() when $default != null:
return $default(_that.changesCursor,_that.done,_that.items,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? changesCursor,  bool? done,  List<SyncChange>? items,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _SnapshotPage():
return $default(_that.changesCursor,_that.done,_that.items,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? changesCursor,  bool? done,  List<SyncChange>? items,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _SnapshotPage() when $default != null:
return $default(_that.changesCursor,_that.done,_that.items,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SnapshotPage implements SnapshotPage {
  const _SnapshotPage({this.changesCursor, this.done, final  List<SyncChange>? items, this.nextCursor}): _items = items;
  factory _SnapshotPage.fromJson(Map<String, dynamic> json) => _$SnapshotPageFromJson(json);

/// when done, the cursor of <code>GET /v1/sync/changes</code>: it picks up every.
///                       change since the snapshot started.
@override final  String? changesCursor;
@override final  bool? done;
 final  List<SyncChange>? _items;
@override List<SyncChange>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// pass back as <code>cursor</code> for the next page; <code>null</code> once done
@override final  String? nextCursor;

/// Create a copy of SnapshotPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SnapshotPageCopyWith<_SnapshotPage> get copyWith => __$SnapshotPageCopyWithImpl<_SnapshotPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SnapshotPageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SnapshotPage&&(identical(other.changesCursor, changesCursor) || other.changesCursor == changesCursor)&&(identical(other.done, done) || other.done == done)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,changesCursor,done,const DeepCollectionEquality().hash(_items),nextCursor);

@override
String toString() {
  return 'SnapshotPage(changesCursor: $changesCursor, done: $done, items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$SnapshotPageCopyWith<$Res> implements $SnapshotPageCopyWith<$Res> {
  factory _$SnapshotPageCopyWith(_SnapshotPage value, $Res Function(_SnapshotPage) _then) = __$SnapshotPageCopyWithImpl;
@override @useResult
$Res call({
 String? changesCursor, bool? done, List<SyncChange>? items, String? nextCursor
});




}
/// @nodoc
class __$SnapshotPageCopyWithImpl<$Res>
    implements _$SnapshotPageCopyWith<$Res> {
  __$SnapshotPageCopyWithImpl(this._self, this._then);

  final _SnapshotPage _self;
  final $Res Function(_SnapshotPage) _then;

/// Create a copy of SnapshotPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? changesCursor = freezed,Object? done = freezed,Object? items = freezed,Object? nextCursor = freezed,}) {
  return _then(_SnapshotPage(
changesCursor: freezed == changesCursor ? _self.changesCursor : changesCursor // ignore: cast_nullable_to_non_nullable
as String?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool?,items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SyncChange>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
