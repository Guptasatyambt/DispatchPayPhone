// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movement_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MovementView {

 MovementActor? get actor;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get balanceAfter; String? get baseUnit;/// the batch moved; <code>null</code> without one
 MovementBatch? get batch;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get batchBalanceAfter;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get enteredQuantity; String? get enteredUnit; String? get godownId; String? get id; String? get initiatorMembershipId; String? get note; DateTime? get postedAt; String? get productId;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get quantity;/// adjustments only
 String? get reason;/// inward documents only
 String? get reference; String? get sku; MovementSource? get source; MovementViewType? get type;/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
 String? get unitFactor;
/// Create a copy of MovementView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovementViewCopyWith<MovementView> get copyWith => _$MovementViewCopyWithImpl<MovementView>(this as MovementView, _$identity);

  /// Serializes this MovementView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MovementView&&(identical(other.actor, actor) || other.actor == actor)&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batch, batch) || other.batch == batch)&&(identical(other.batchBalanceAfter, batchBalanceAfter) || other.batchBalanceAfter == batchBalanceAfter)&&(identical(other.enteredQuantity, enteredQuantity) || other.enteredQuantity == enteredQuantity)&&(identical(other.enteredUnit, enteredUnit) || other.enteredUnit == enteredUnit)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.id, id) || other.id == id)&&(identical(other.initiatorMembershipId, initiatorMembershipId) || other.initiatorMembershipId == initiatorMembershipId)&&(identical(other.note, note) || other.note == note)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.source, source) || other.source == source)&&(identical(other.type, type) || other.type == type)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,actor,balanceAfter,baseUnit,batch,batchBalanceAfter,enteredQuantity,enteredUnit,godownId,id,initiatorMembershipId,note,postedAt,productId,quantity,reason,reference,sku,source,type,unitFactor]);

@override
String toString() {
  return 'MovementView(actor: $actor, balanceAfter: $balanceAfter, baseUnit: $baseUnit, batch: $batch, batchBalanceAfter: $batchBalanceAfter, enteredQuantity: $enteredQuantity, enteredUnit: $enteredUnit, godownId: $godownId, id: $id, initiatorMembershipId: $initiatorMembershipId, note: $note, postedAt: $postedAt, productId: $productId, quantity: $quantity, reason: $reason, reference: $reference, sku: $sku, source: $source, type: $type, unitFactor: $unitFactor)';
}


}

/// @nodoc
abstract mixin class $MovementViewCopyWith<$Res>  {
  factory $MovementViewCopyWith(MovementView value, $Res Function(MovementView) _then) = _$MovementViewCopyWithImpl;
@useResult
$Res call({
 MovementActor? actor, String? balanceAfter, String? baseUnit, MovementBatch? batch, String? batchBalanceAfter, String? enteredQuantity, String? enteredUnit, String? godownId, String? id, String? initiatorMembershipId, String? note, DateTime? postedAt, String? productId, String? quantity, String? reason, String? reference, String? sku, MovementSource? source, MovementViewType? type, String? unitFactor
});


$MovementActorCopyWith<$Res>? get actor;$MovementBatchCopyWith<$Res>? get batch;$MovementSourceCopyWith<$Res>? get source;

}
/// @nodoc
class _$MovementViewCopyWithImpl<$Res>
    implements $MovementViewCopyWith<$Res> {
  _$MovementViewCopyWithImpl(this._self, this._then);

  final MovementView _self;
  final $Res Function(MovementView) _then;

/// Create a copy of MovementView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? actor = freezed,Object? balanceAfter = freezed,Object? baseUnit = freezed,Object? batch = freezed,Object? batchBalanceAfter = freezed,Object? enteredQuantity = freezed,Object? enteredUnit = freezed,Object? godownId = freezed,Object? id = freezed,Object? initiatorMembershipId = freezed,Object? note = freezed,Object? postedAt = freezed,Object? productId = freezed,Object? quantity = freezed,Object? reason = freezed,Object? reference = freezed,Object? sku = freezed,Object? source = freezed,Object? type = freezed,Object? unitFactor = freezed,}) {
  return _then(_self.copyWith(
actor: freezed == actor ? _self.actor : actor // ignore: cast_nullable_to_non_nullable
as MovementActor?,balanceAfter: freezed == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batch: freezed == batch ? _self.batch : batch // ignore: cast_nullable_to_non_nullable
as MovementBatch?,batchBalanceAfter: freezed == batchBalanceAfter ? _self.batchBalanceAfter : batchBalanceAfter // ignore: cast_nullable_to_non_nullable
as String?,enteredQuantity: freezed == enteredQuantity ? _self.enteredQuantity : enteredQuantity // ignore: cast_nullable_to_non_nullable
as String?,enteredUnit: freezed == enteredUnit ? _self.enteredUnit : enteredUnit // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,initiatorMembershipId: freezed == initiatorMembershipId ? _self.initiatorMembershipId : initiatorMembershipId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,postedAt: freezed == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MovementSource?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MovementViewType?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of MovementView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MovementActorCopyWith<$Res>? get actor {
    if (_self.actor == null) {
    return null;
  }

  return $MovementActorCopyWith<$Res>(_self.actor!, (value) {
    return _then(_self.copyWith(actor: value));
  });
}/// Create a copy of MovementView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MovementBatchCopyWith<$Res>? get batch {
    if (_self.batch == null) {
    return null;
  }

  return $MovementBatchCopyWith<$Res>(_self.batch!, (value) {
    return _then(_self.copyWith(batch: value));
  });
}/// Create a copy of MovementView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MovementSourceCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $MovementSourceCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [MovementView].
extension MovementViewPatterns on MovementView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MovementView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MovementView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MovementView value)  $default,){
final _that = this;
switch (_that) {
case _MovementView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MovementView value)?  $default,){
final _that = this;
switch (_that) {
case _MovementView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MovementActor? actor,  String? balanceAfter,  String? baseUnit,  MovementBatch? batch,  String? batchBalanceAfter,  String? enteredQuantity,  String? enteredUnit,  String? godownId,  String? id,  String? initiatorMembershipId,  String? note,  DateTime? postedAt,  String? productId,  String? quantity,  String? reason,  String? reference,  String? sku,  MovementSource? source,  MovementViewType? type,  String? unitFactor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MovementView() when $default != null:
return $default(_that.actor,_that.balanceAfter,_that.baseUnit,_that.batch,_that.batchBalanceAfter,_that.enteredQuantity,_that.enteredUnit,_that.godownId,_that.id,_that.initiatorMembershipId,_that.note,_that.postedAt,_that.productId,_that.quantity,_that.reason,_that.reference,_that.sku,_that.source,_that.type,_that.unitFactor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MovementActor? actor,  String? balanceAfter,  String? baseUnit,  MovementBatch? batch,  String? batchBalanceAfter,  String? enteredQuantity,  String? enteredUnit,  String? godownId,  String? id,  String? initiatorMembershipId,  String? note,  DateTime? postedAt,  String? productId,  String? quantity,  String? reason,  String? reference,  String? sku,  MovementSource? source,  MovementViewType? type,  String? unitFactor)  $default,) {final _that = this;
switch (_that) {
case _MovementView():
return $default(_that.actor,_that.balanceAfter,_that.baseUnit,_that.batch,_that.batchBalanceAfter,_that.enteredQuantity,_that.enteredUnit,_that.godownId,_that.id,_that.initiatorMembershipId,_that.note,_that.postedAt,_that.productId,_that.quantity,_that.reason,_that.reference,_that.sku,_that.source,_that.type,_that.unitFactor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MovementActor? actor,  String? balanceAfter,  String? baseUnit,  MovementBatch? batch,  String? batchBalanceAfter,  String? enteredQuantity,  String? enteredUnit,  String? godownId,  String? id,  String? initiatorMembershipId,  String? note,  DateTime? postedAt,  String? productId,  String? quantity,  String? reason,  String? reference,  String? sku,  MovementSource? source,  MovementViewType? type,  String? unitFactor)?  $default,) {final _that = this;
switch (_that) {
case _MovementView() when $default != null:
return $default(_that.actor,_that.balanceAfter,_that.baseUnit,_that.batch,_that.batchBalanceAfter,_that.enteredQuantity,_that.enteredUnit,_that.godownId,_that.id,_that.initiatorMembershipId,_that.note,_that.postedAt,_that.productId,_that.quantity,_that.reason,_that.reference,_that.sku,_that.source,_that.type,_that.unitFactor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MovementView implements MovementView {
  const _MovementView({this.actor, this.balanceAfter, this.baseUnit, this.batch, this.batchBalanceAfter, this.enteredQuantity, this.enteredUnit, this.godownId, this.id, this.initiatorMembershipId, this.note, this.postedAt, this.productId, this.quantity, this.reason, this.reference, this.sku, this.source, this.type, this.unitFactor});
  factory _MovementView.fromJson(Map<String, dynamic> json) => _$MovementViewFromJson(json);

@override final  MovementActor? actor;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? balanceAfter;
@override final  String? baseUnit;
/// the batch moved; <code>null</code> without one
@override final  MovementBatch? batch;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? batchBalanceAfter;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? enteredQuantity;
@override final  String? enteredUnit;
@override final  String? godownId;
@override final  String? id;
@override final  String? initiatorMembershipId;
@override final  String? note;
@override final  DateTime? postedAt;
@override final  String? productId;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? quantity;
/// adjustments only
@override final  String? reason;
/// inward documents only
@override final  String? reference;
@override final  String? sku;
@override final  MovementSource? source;
@override final  MovementViewType? type;
/// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
@override final  String? unitFactor;

/// Create a copy of MovementView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MovementViewCopyWith<_MovementView> get copyWith => __$MovementViewCopyWithImpl<_MovementView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MovementViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MovementView&&(identical(other.actor, actor) || other.actor == actor)&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.baseUnit, baseUnit) || other.baseUnit == baseUnit)&&(identical(other.batch, batch) || other.batch == batch)&&(identical(other.batchBalanceAfter, batchBalanceAfter) || other.batchBalanceAfter == batchBalanceAfter)&&(identical(other.enteredQuantity, enteredQuantity) || other.enteredQuantity == enteredQuantity)&&(identical(other.enteredUnit, enteredUnit) || other.enteredUnit == enteredUnit)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.id, id) || other.id == id)&&(identical(other.initiatorMembershipId, initiatorMembershipId) || other.initiatorMembershipId == initiatorMembershipId)&&(identical(other.note, note) || other.note == note)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.source, source) || other.source == source)&&(identical(other.type, type) || other.type == type)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,actor,balanceAfter,baseUnit,batch,batchBalanceAfter,enteredQuantity,enteredUnit,godownId,id,initiatorMembershipId,note,postedAt,productId,quantity,reason,reference,sku,source,type,unitFactor]);

@override
String toString() {
  return 'MovementView(actor: $actor, balanceAfter: $balanceAfter, baseUnit: $baseUnit, batch: $batch, batchBalanceAfter: $batchBalanceAfter, enteredQuantity: $enteredQuantity, enteredUnit: $enteredUnit, godownId: $godownId, id: $id, initiatorMembershipId: $initiatorMembershipId, note: $note, postedAt: $postedAt, productId: $productId, quantity: $quantity, reason: $reason, reference: $reference, sku: $sku, source: $source, type: $type, unitFactor: $unitFactor)';
}


}

/// @nodoc
abstract mixin class _$MovementViewCopyWith<$Res> implements $MovementViewCopyWith<$Res> {
  factory _$MovementViewCopyWith(_MovementView value, $Res Function(_MovementView) _then) = __$MovementViewCopyWithImpl;
@override @useResult
$Res call({
 MovementActor? actor, String? balanceAfter, String? baseUnit, MovementBatch? batch, String? batchBalanceAfter, String? enteredQuantity, String? enteredUnit, String? godownId, String? id, String? initiatorMembershipId, String? note, DateTime? postedAt, String? productId, String? quantity, String? reason, String? reference, String? sku, MovementSource? source, MovementViewType? type, String? unitFactor
});


@override $MovementActorCopyWith<$Res>? get actor;@override $MovementBatchCopyWith<$Res>? get batch;@override $MovementSourceCopyWith<$Res>? get source;

}
/// @nodoc
class __$MovementViewCopyWithImpl<$Res>
    implements _$MovementViewCopyWith<$Res> {
  __$MovementViewCopyWithImpl(this._self, this._then);

  final _MovementView _self;
  final $Res Function(_MovementView) _then;

/// Create a copy of MovementView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? actor = freezed,Object? balanceAfter = freezed,Object? baseUnit = freezed,Object? batch = freezed,Object? batchBalanceAfter = freezed,Object? enteredQuantity = freezed,Object? enteredUnit = freezed,Object? godownId = freezed,Object? id = freezed,Object? initiatorMembershipId = freezed,Object? note = freezed,Object? postedAt = freezed,Object? productId = freezed,Object? quantity = freezed,Object? reason = freezed,Object? reference = freezed,Object? sku = freezed,Object? source = freezed,Object? type = freezed,Object? unitFactor = freezed,}) {
  return _then(_MovementView(
actor: freezed == actor ? _self.actor : actor // ignore: cast_nullable_to_non_nullable
as MovementActor?,balanceAfter: freezed == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as String?,baseUnit: freezed == baseUnit ? _self.baseUnit : baseUnit // ignore: cast_nullable_to_non_nullable
as String?,batch: freezed == batch ? _self.batch : batch // ignore: cast_nullable_to_non_nullable
as MovementBatch?,batchBalanceAfter: freezed == batchBalanceAfter ? _self.batchBalanceAfter : batchBalanceAfter // ignore: cast_nullable_to_non_nullable
as String?,enteredQuantity: freezed == enteredQuantity ? _self.enteredQuantity : enteredQuantity // ignore: cast_nullable_to_non_nullable
as String?,enteredUnit: freezed == enteredUnit ? _self.enteredUnit : enteredUnit // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,initiatorMembershipId: freezed == initiatorMembershipId ? _self.initiatorMembershipId : initiatorMembershipId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,postedAt: freezed == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MovementSource?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MovementViewType?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of MovementView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MovementActorCopyWith<$Res>? get actor {
    if (_self.actor == null) {
    return null;
  }

  return $MovementActorCopyWith<$Res>(_self.actor!, (value) {
    return _then(_self.copyWith(actor: value));
  });
}/// Create a copy of MovementView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MovementBatchCopyWith<$Res>? get batch {
    if (_self.batch == null) {
    return null;
  }

  return $MovementBatchCopyWith<$Res>(_self.batch!, (value) {
    return _then(_self.copyWith(batch: value));
  });
}/// Create a copy of MovementView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MovementSourceCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $MovementSourceCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

// dart format on
