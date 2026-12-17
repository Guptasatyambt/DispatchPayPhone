// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_feed.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationFeed {

 NotificationFeedChannel? get channel; List<SmsDeliveryView>? get deliveries; List<NotificationView>? get items; String? get nextCursor; int? get unreadCount;
/// Create a copy of NotificationFeed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationFeedCopyWith<NotificationFeed> get copyWith => _$NotificationFeedCopyWithImpl<NotificationFeed>(this as NotificationFeed, _$identity);

  /// Serializes this NotificationFeed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationFeed&&(identical(other.channel, channel) || other.channel == channel)&&const DeepCollectionEquality().equals(other.deliveries, deliveries)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,channel,const DeepCollectionEquality().hash(deliveries),const DeepCollectionEquality().hash(items),nextCursor,unreadCount);

@override
String toString() {
  return 'NotificationFeed(channel: $channel, deliveries: $deliveries, items: $items, nextCursor: $nextCursor, unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class $NotificationFeedCopyWith<$Res>  {
  factory $NotificationFeedCopyWith(NotificationFeed value, $Res Function(NotificationFeed) _then) = _$NotificationFeedCopyWithImpl;
@useResult
$Res call({
 NotificationFeedChannel? channel, List<SmsDeliveryView>? deliveries, List<NotificationView>? items, String? nextCursor, int? unreadCount
});




}
/// @nodoc
class _$NotificationFeedCopyWithImpl<$Res>
    implements $NotificationFeedCopyWith<$Res> {
  _$NotificationFeedCopyWithImpl(this._self, this._then);

  final NotificationFeed _self;
  final $Res Function(NotificationFeed) _then;

/// Create a copy of NotificationFeed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? channel = freezed,Object? deliveries = freezed,Object? items = freezed,Object? nextCursor = freezed,Object? unreadCount = freezed,}) {
  return _then(_self.copyWith(
channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as NotificationFeedChannel?,deliveries: freezed == deliveries ? _self.deliveries : deliveries // ignore: cast_nullable_to_non_nullable
as List<SmsDeliveryView>?,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NotificationView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,unreadCount: freezed == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationFeed].
extension NotificationFeedPatterns on NotificationFeed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationFeed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationFeed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationFeed value)  $default,){
final _that = this;
switch (_that) {
case _NotificationFeed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationFeed value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationFeed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NotificationFeedChannel? channel,  List<SmsDeliveryView>? deliveries,  List<NotificationView>? items,  String? nextCursor,  int? unreadCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationFeed() when $default != null:
return $default(_that.channel,_that.deliveries,_that.items,_that.nextCursor,_that.unreadCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NotificationFeedChannel? channel,  List<SmsDeliveryView>? deliveries,  List<NotificationView>? items,  String? nextCursor,  int? unreadCount)  $default,) {final _that = this;
switch (_that) {
case _NotificationFeed():
return $default(_that.channel,_that.deliveries,_that.items,_that.nextCursor,_that.unreadCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NotificationFeedChannel? channel,  List<SmsDeliveryView>? deliveries,  List<NotificationView>? items,  String? nextCursor,  int? unreadCount)?  $default,) {final _that = this;
switch (_that) {
case _NotificationFeed() when $default != null:
return $default(_that.channel,_that.deliveries,_that.items,_that.nextCursor,_that.unreadCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationFeed implements NotificationFeed {
  const _NotificationFeed({this.channel, final  List<SmsDeliveryView>? deliveries, final  List<NotificationView>? items, this.nextCursor, this.unreadCount}): _deliveries = deliveries,_items = items;
  factory _NotificationFeed.fromJson(Map<String, dynamic> json) => _$NotificationFeedFromJson(json);

@override final  NotificationFeedChannel? channel;
 final  List<SmsDeliveryView>? _deliveries;
@override List<SmsDeliveryView>? get deliveries {
  final value = _deliveries;
  if (value == null) return null;
  if (_deliveries is EqualUnmodifiableListView) return _deliveries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<NotificationView>? _items;
@override List<NotificationView>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? nextCursor;
@override final  int? unreadCount;

/// Create a copy of NotificationFeed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationFeedCopyWith<_NotificationFeed> get copyWith => __$NotificationFeedCopyWithImpl<_NotificationFeed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationFeedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationFeed&&(identical(other.channel, channel) || other.channel == channel)&&const DeepCollectionEquality().equals(other._deliveries, _deliveries)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,channel,const DeepCollectionEquality().hash(_deliveries),const DeepCollectionEquality().hash(_items),nextCursor,unreadCount);

@override
String toString() {
  return 'NotificationFeed(channel: $channel, deliveries: $deliveries, items: $items, nextCursor: $nextCursor, unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class _$NotificationFeedCopyWith<$Res> implements $NotificationFeedCopyWith<$Res> {
  factory _$NotificationFeedCopyWith(_NotificationFeed value, $Res Function(_NotificationFeed) _then) = __$NotificationFeedCopyWithImpl;
@override @useResult
$Res call({
 NotificationFeedChannel? channel, List<SmsDeliveryView>? deliveries, List<NotificationView>? items, String? nextCursor, int? unreadCount
});




}
/// @nodoc
class __$NotificationFeedCopyWithImpl<$Res>
    implements _$NotificationFeedCopyWith<$Res> {
  __$NotificationFeedCopyWithImpl(this._self, this._then);

  final _NotificationFeed _self;
  final $Res Function(_NotificationFeed) _then;

/// Create a copy of NotificationFeed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? channel = freezed,Object? deliveries = freezed,Object? items = freezed,Object? nextCursor = freezed,Object? unreadCount = freezed,}) {
  return _then(_NotificationFeed(
channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as NotificationFeedChannel?,deliveries: freezed == deliveries ? _self._deliveries : deliveries // ignore: cast_nullable_to_non_nullable
as List<SmsDeliveryView>?,items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NotificationView>?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,unreadCount: freezed == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
