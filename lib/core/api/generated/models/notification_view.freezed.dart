// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationView {

 String? get body; DateTime? get createdAt; String? get id; DateTime? get readAt; String? get resourceId; String? get resourceType; String? get title; String? get type;
/// Create a copy of NotificationView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationViewCopyWith<NotificationView> get copyWith => _$NotificationViewCopyWithImpl<NotificationView>(this as NotificationView, _$identity);

  /// Serializes this NotificationView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationView&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,body,createdAt,id,readAt,resourceId,resourceType,title,type);

@override
String toString() {
  return 'NotificationView(body: $body, createdAt: $createdAt, id: $id, readAt: $readAt, resourceId: $resourceId, resourceType: $resourceType, title: $title, type: $type)';
}


}

/// @nodoc
abstract mixin class $NotificationViewCopyWith<$Res>  {
  factory $NotificationViewCopyWith(NotificationView value, $Res Function(NotificationView) _then) = _$NotificationViewCopyWithImpl;
@useResult
$Res call({
 String? body, DateTime? createdAt, String? id, DateTime? readAt, String? resourceId, String? resourceType, String? title, String? type
});




}
/// @nodoc
class _$NotificationViewCopyWithImpl<$Res>
    implements $NotificationViewCopyWith<$Res> {
  _$NotificationViewCopyWithImpl(this._self, this._then);

  final NotificationView _self;
  final $Res Function(NotificationView) _then;

/// Create a copy of NotificationView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? body = freezed,Object? createdAt = freezed,Object? id = freezed,Object? readAt = freezed,Object? resourceId = freezed,Object? resourceType = freezed,Object? title = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as String?,resourceType: freezed == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationView].
extension NotificationViewPatterns on NotificationView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationView value)  $default,){
final _that = this;
switch (_that) {
case _NotificationView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationView value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? body,  DateTime? createdAt,  String? id,  DateTime? readAt,  String? resourceId,  String? resourceType,  String? title,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationView() when $default != null:
return $default(_that.body,_that.createdAt,_that.id,_that.readAt,_that.resourceId,_that.resourceType,_that.title,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? body,  DateTime? createdAt,  String? id,  DateTime? readAt,  String? resourceId,  String? resourceType,  String? title,  String? type)  $default,) {final _that = this;
switch (_that) {
case _NotificationView():
return $default(_that.body,_that.createdAt,_that.id,_that.readAt,_that.resourceId,_that.resourceType,_that.title,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? body,  DateTime? createdAt,  String? id,  DateTime? readAt,  String? resourceId,  String? resourceType,  String? title,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _NotificationView() when $default != null:
return $default(_that.body,_that.createdAt,_that.id,_that.readAt,_that.resourceId,_that.resourceType,_that.title,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationView implements NotificationView {
  const _NotificationView({this.body, this.createdAt, this.id, this.readAt, this.resourceId, this.resourceType, this.title, this.type});
  factory _NotificationView.fromJson(Map<String, dynamic> json) => _$NotificationViewFromJson(json);

@override final  String? body;
@override final  DateTime? createdAt;
@override final  String? id;
@override final  DateTime? readAt;
@override final  String? resourceId;
@override final  String? resourceType;
@override final  String? title;
@override final  String? type;

/// Create a copy of NotificationView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationViewCopyWith<_NotificationView> get copyWith => __$NotificationViewCopyWithImpl<_NotificationView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationView&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.id, id) || other.id == id)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,body,createdAt,id,readAt,resourceId,resourceType,title,type);

@override
String toString() {
  return 'NotificationView(body: $body, createdAt: $createdAt, id: $id, readAt: $readAt, resourceId: $resourceId, resourceType: $resourceType, title: $title, type: $type)';
}


}

/// @nodoc
abstract mixin class _$NotificationViewCopyWith<$Res> implements $NotificationViewCopyWith<$Res> {
  factory _$NotificationViewCopyWith(_NotificationView value, $Res Function(_NotificationView) _then) = __$NotificationViewCopyWithImpl;
@override @useResult
$Res call({
 String? body, DateTime? createdAt, String? id, DateTime? readAt, String? resourceId, String? resourceType, String? title, String? type
});




}
/// @nodoc
class __$NotificationViewCopyWithImpl<$Res>
    implements _$NotificationViewCopyWith<$Res> {
  __$NotificationViewCopyWithImpl(this._self, this._then);

  final _NotificationView _self;
  final $Res Function(_NotificationView) _then;

/// Create a copy of NotificationView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? body = freezed,Object? createdAt = freezed,Object? id = freezed,Object? readAt = freezed,Object? resourceId = freezed,Object? resourceType = freezed,Object? title = freezed,Object? type = freezed,}) {
  return _then(_NotificationView(
body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as String?,resourceType: freezed == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
