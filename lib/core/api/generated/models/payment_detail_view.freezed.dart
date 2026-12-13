// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_detail_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentDetailView {

 PaymentItemView? get item; List<SettlementView>? get settlements;
/// Create a copy of PaymentDetailView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentDetailViewCopyWith<PaymentDetailView> get copyWith => _$PaymentDetailViewCopyWithImpl<PaymentDetailView>(this as PaymentDetailView, _$identity);

  /// Serializes this PaymentDetailView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentDetailView&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other.settlements, settlements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,const DeepCollectionEquality().hash(settlements));

@override
String toString() {
  return 'PaymentDetailView(item: $item, settlements: $settlements)';
}


}

/// @nodoc
abstract mixin class $PaymentDetailViewCopyWith<$Res>  {
  factory $PaymentDetailViewCopyWith(PaymentDetailView value, $Res Function(PaymentDetailView) _then) = _$PaymentDetailViewCopyWithImpl;
@useResult
$Res call({
 PaymentItemView? item, List<SettlementView>? settlements
});


$PaymentItemViewCopyWith<$Res>? get item;

}
/// @nodoc
class _$PaymentDetailViewCopyWithImpl<$Res>
    implements $PaymentDetailViewCopyWith<$Res> {
  _$PaymentDetailViewCopyWithImpl(this._self, this._then);

  final PaymentDetailView _self;
  final $Res Function(PaymentDetailView) _then;

/// Create a copy of PaymentDetailView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = freezed,Object? settlements = freezed,}) {
  return _then(_self.copyWith(
item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as PaymentItemView?,settlements: freezed == settlements ? _self.settlements : settlements // ignore: cast_nullable_to_non_nullable
as List<SettlementView>?,
  ));
}
/// Create a copy of PaymentDetailView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentItemViewCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $PaymentItemViewCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [PaymentDetailView].
extension PaymentDetailViewPatterns on PaymentDetailView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentDetailView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentDetailView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentDetailView value)  $default,){
final _that = this;
switch (_that) {
case _PaymentDetailView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentDetailView value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentDetailView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PaymentItemView? item,  List<SettlementView>? settlements)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentDetailView() when $default != null:
return $default(_that.item,_that.settlements);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PaymentItemView? item,  List<SettlementView>? settlements)  $default,) {final _that = this;
switch (_that) {
case _PaymentDetailView():
return $default(_that.item,_that.settlements);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PaymentItemView? item,  List<SettlementView>? settlements)?  $default,) {final _that = this;
switch (_that) {
case _PaymentDetailView() when $default != null:
return $default(_that.item,_that.settlements);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentDetailView implements PaymentDetailView {
  const _PaymentDetailView({this.item, final  List<SettlementView>? settlements}): _settlements = settlements;
  factory _PaymentDetailView.fromJson(Map<String, dynamic> json) => _$PaymentDetailViewFromJson(json);

@override final  PaymentItemView? item;
 final  List<SettlementView>? _settlements;
@override List<SettlementView>? get settlements {
  final value = _settlements;
  if (value == null) return null;
  if (_settlements is EqualUnmodifiableListView) return _settlements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of PaymentDetailView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentDetailViewCopyWith<_PaymentDetailView> get copyWith => __$PaymentDetailViewCopyWithImpl<_PaymentDetailView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentDetailViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentDetailView&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other._settlements, _settlements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,const DeepCollectionEquality().hash(_settlements));

@override
String toString() {
  return 'PaymentDetailView(item: $item, settlements: $settlements)';
}


}

/// @nodoc
abstract mixin class _$PaymentDetailViewCopyWith<$Res> implements $PaymentDetailViewCopyWith<$Res> {
  factory _$PaymentDetailViewCopyWith(_PaymentDetailView value, $Res Function(_PaymentDetailView) _then) = __$PaymentDetailViewCopyWithImpl;
@override @useResult
$Res call({
 PaymentItemView? item, List<SettlementView>? settlements
});


@override $PaymentItemViewCopyWith<$Res>? get item;

}
/// @nodoc
class __$PaymentDetailViewCopyWithImpl<$Res>
    implements _$PaymentDetailViewCopyWith<$Res> {
  __$PaymentDetailViewCopyWithImpl(this._self, this._then);

  final _PaymentDetailView _self;
  final $Res Function(_PaymentDetailView) _then;

/// Create a copy of PaymentDetailView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = freezed,Object? settlements = freezed,}) {
  return _then(_PaymentDetailView(
item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as PaymentItemView?,settlements: freezed == settlements ? _self._settlements : settlements // ignore: cast_nullable_to_non_nullable
as List<SettlementView>?,
  ));
}

/// Create a copy of PaymentDetailView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentItemViewCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $PaymentItemViewCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

// dart format on
