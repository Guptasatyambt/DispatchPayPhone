// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aging.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Aging {

 String? get asOf; List<AgingCustomerRow>? get customers; AgingAmounts? get total;
/// Create a copy of Aging
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgingCopyWith<Aging> get copyWith => _$AgingCopyWithImpl<Aging>(this as Aging, _$identity);

  /// Serializes this Aging to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Aging&&(identical(other.asOf, asOf) || other.asOf == asOf)&&const DeepCollectionEquality().equals(other.customers, customers)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,const DeepCollectionEquality().hash(customers),total);

@override
String toString() {
  return 'Aging(asOf: $asOf, customers: $customers, total: $total)';
}


}

/// @nodoc
abstract mixin class $AgingCopyWith<$Res>  {
  factory $AgingCopyWith(Aging value, $Res Function(Aging) _then) = _$AgingCopyWithImpl;
@useResult
$Res call({
 String? asOf, List<AgingCustomerRow>? customers, AgingAmounts? total
});


$AgingAmountsCopyWith<$Res>? get total;

}
/// @nodoc
class _$AgingCopyWithImpl<$Res>
    implements $AgingCopyWith<$Res> {
  _$AgingCopyWithImpl(this._self, this._then);

  final Aging _self;
  final $Res Function(Aging) _then;

/// Create a copy of Aging
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asOf = freezed,Object? customers = freezed,Object? total = freezed,}) {
  return _then(_self.copyWith(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,customers: freezed == customers ? _self.customers : customers // ignore: cast_nullable_to_non_nullable
as List<AgingCustomerRow>?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as AgingAmounts?,
  ));
}
/// Create a copy of Aging
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgingAmountsCopyWith<$Res>? get total {
    if (_self.total == null) {
    return null;
  }

  return $AgingAmountsCopyWith<$Res>(_self.total!, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// Adds pattern-matching-related methods to [Aging].
extension AgingPatterns on Aging {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Aging value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Aging() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Aging value)  $default,){
final _that = this;
switch (_that) {
case _Aging():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Aging value)?  $default,){
final _that = this;
switch (_that) {
case _Aging() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? asOf,  List<AgingCustomerRow>? customers,  AgingAmounts? total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Aging() when $default != null:
return $default(_that.asOf,_that.customers,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? asOf,  List<AgingCustomerRow>? customers,  AgingAmounts? total)  $default,) {final _that = this;
switch (_that) {
case _Aging():
return $default(_that.asOf,_that.customers,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? asOf,  List<AgingCustomerRow>? customers,  AgingAmounts? total)?  $default,) {final _that = this;
switch (_that) {
case _Aging() when $default != null:
return $default(_that.asOf,_that.customers,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Aging implements Aging {
  const _Aging({this.asOf, final  List<AgingCustomerRow>? customers, this.total}): _customers = customers;
  factory _Aging.fromJson(Map<String, dynamic> json) => _$AgingFromJson(json);

@override final  String? asOf;
 final  List<AgingCustomerRow>? _customers;
@override List<AgingCustomerRow>? get customers {
  final value = _customers;
  if (value == null) return null;
  if (_customers is EqualUnmodifiableListView) return _customers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  AgingAmounts? total;

/// Create a copy of Aging
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgingCopyWith<_Aging> get copyWith => __$AgingCopyWithImpl<_Aging>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AgingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Aging&&(identical(other.asOf, asOf) || other.asOf == asOf)&&const DeepCollectionEquality().equals(other._customers, _customers)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,const DeepCollectionEquality().hash(_customers),total);

@override
String toString() {
  return 'Aging(asOf: $asOf, customers: $customers, total: $total)';
}


}

/// @nodoc
abstract mixin class _$AgingCopyWith<$Res> implements $AgingCopyWith<$Res> {
  factory _$AgingCopyWith(_Aging value, $Res Function(_Aging) _then) = __$AgingCopyWithImpl;
@override @useResult
$Res call({
 String? asOf, List<AgingCustomerRow>? customers, AgingAmounts? total
});


@override $AgingAmountsCopyWith<$Res>? get total;

}
/// @nodoc
class __$AgingCopyWithImpl<$Res>
    implements _$AgingCopyWith<$Res> {
  __$AgingCopyWithImpl(this._self, this._then);

  final _Aging _self;
  final $Res Function(_Aging) _then;

/// Create a copy of Aging
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asOf = freezed,Object? customers = freezed,Object? total = freezed,}) {
  return _then(_Aging(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,customers: freezed == customers ? _self._customers : customers // ignore: cast_nullable_to_non_nullable
as List<AgingCustomerRow>?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as AgingAmounts?,
  ));
}

/// Create a copy of Aging
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgingAmountsCopyWith<$Res>? get total {
    if (_self.total == null) {
    return null;
  }

  return $AgingAmountsCopyWith<$Res>(_self.total!, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}

// dart format on
