// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_cancellation_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderCancellationView {

 DateTime? get cancelledAt; String? get cancelledByMembershipId; String? get id; List<CancellationLineView>? get lines; String? get note; OrderCancellationViewReason? get reason;
/// Create a copy of OrderCancellationView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCancellationViewCopyWith<OrderCancellationView> get copyWith => _$OrderCancellationViewCopyWithImpl<OrderCancellationView>(this as OrderCancellationView, _$identity);

  /// Serializes this OrderCancellationView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderCancellationView&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.cancelledByMembershipId, cancelledByMembershipId) || other.cancelledByMembershipId == cancelledByMembershipId)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cancelledAt,cancelledByMembershipId,id,const DeepCollectionEquality().hash(lines),note,reason);

@override
String toString() {
  return 'OrderCancellationView(cancelledAt: $cancelledAt, cancelledByMembershipId: $cancelledByMembershipId, id: $id, lines: $lines, note: $note, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $OrderCancellationViewCopyWith<$Res>  {
  factory $OrderCancellationViewCopyWith(OrderCancellationView value, $Res Function(OrderCancellationView) _then) = _$OrderCancellationViewCopyWithImpl;
@useResult
$Res call({
 DateTime? cancelledAt, String? cancelledByMembershipId, String? id, List<CancellationLineView>? lines, String? note, OrderCancellationViewReason? reason
});




}
/// @nodoc
class _$OrderCancellationViewCopyWithImpl<$Res>
    implements $OrderCancellationViewCopyWith<$Res> {
  _$OrderCancellationViewCopyWithImpl(this._self, this._then);

  final OrderCancellationView _self;
  final $Res Function(OrderCancellationView) _then;

/// Create a copy of OrderCancellationView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cancelledAt = freezed,Object? cancelledByMembershipId = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? reason = freezed,}) {
  return _then(_self.copyWith(
cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledByMembershipId: freezed == cancelledByMembershipId ? _self.cancelledByMembershipId : cancelledByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<CancellationLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as OrderCancellationViewReason?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderCancellationView].
extension OrderCancellationViewPatterns on OrderCancellationView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderCancellationView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderCancellationView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderCancellationView value)  $default,){
final _that = this;
switch (_that) {
case _OrderCancellationView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderCancellationView value)?  $default,){
final _that = this;
switch (_that) {
case _OrderCancellationView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? cancelledAt,  String? cancelledByMembershipId,  String? id,  List<CancellationLineView>? lines,  String? note,  OrderCancellationViewReason? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderCancellationView() when $default != null:
return $default(_that.cancelledAt,_that.cancelledByMembershipId,_that.id,_that.lines,_that.note,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? cancelledAt,  String? cancelledByMembershipId,  String? id,  List<CancellationLineView>? lines,  String? note,  OrderCancellationViewReason? reason)  $default,) {final _that = this;
switch (_that) {
case _OrderCancellationView():
return $default(_that.cancelledAt,_that.cancelledByMembershipId,_that.id,_that.lines,_that.note,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? cancelledAt,  String? cancelledByMembershipId,  String? id,  List<CancellationLineView>? lines,  String? note,  OrderCancellationViewReason? reason)?  $default,) {final _that = this;
switch (_that) {
case _OrderCancellationView() when $default != null:
return $default(_that.cancelledAt,_that.cancelledByMembershipId,_that.id,_that.lines,_that.note,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderCancellationView implements OrderCancellationView {
  const _OrderCancellationView({this.cancelledAt, this.cancelledByMembershipId, this.id, final  List<CancellationLineView>? lines, this.note, this.reason}): _lines = lines;
  factory _OrderCancellationView.fromJson(Map<String, dynamic> json) => _$OrderCancellationViewFromJson(json);

@override final  DateTime? cancelledAt;
@override final  String? cancelledByMembershipId;
@override final  String? id;
 final  List<CancellationLineView>? _lines;
@override List<CancellationLineView>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
@override final  OrderCancellationViewReason? reason;

/// Create a copy of OrderCancellationView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCancellationViewCopyWith<_OrderCancellationView> get copyWith => __$OrderCancellationViewCopyWithImpl<_OrderCancellationView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderCancellationViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderCancellationView&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.cancelledByMembershipId, cancelledByMembershipId) || other.cancelledByMembershipId == cancelledByMembershipId)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cancelledAt,cancelledByMembershipId,id,const DeepCollectionEquality().hash(_lines),note,reason);

@override
String toString() {
  return 'OrderCancellationView(cancelledAt: $cancelledAt, cancelledByMembershipId: $cancelledByMembershipId, id: $id, lines: $lines, note: $note, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$OrderCancellationViewCopyWith<$Res> implements $OrderCancellationViewCopyWith<$Res> {
  factory _$OrderCancellationViewCopyWith(_OrderCancellationView value, $Res Function(_OrderCancellationView) _then) = __$OrderCancellationViewCopyWithImpl;
@override @useResult
$Res call({
 DateTime? cancelledAt, String? cancelledByMembershipId, String? id, List<CancellationLineView>? lines, String? note, OrderCancellationViewReason? reason
});




}
/// @nodoc
class __$OrderCancellationViewCopyWithImpl<$Res>
    implements _$OrderCancellationViewCopyWith<$Res> {
  __$OrderCancellationViewCopyWithImpl(this._self, this._then);

  final _OrderCancellationView _self;
  final $Res Function(_OrderCancellationView) _then;

/// Create a copy of OrderCancellationView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cancelledAt = freezed,Object? cancelledByMembershipId = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? reason = freezed,}) {
  return _then(_OrderCancellationView(
cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledByMembershipId: freezed == cancelledByMembershipId ? _self.cancelledByMembershipId : cancelledByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<CancellationLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as OrderCancellationViewReason?,
  ));
}


}

// dart format on
