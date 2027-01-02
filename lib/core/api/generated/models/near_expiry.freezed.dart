// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'near_expiry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NearExpiry {

 String? get asOf;/// the window: batches expiring within this many days of <code>asOf</code> are near expiry
 int? get days; String? get godownId; List<NearExpiryRow>? get rows; NearExpiryTotals? get totals;
/// Create a copy of NearExpiry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NearExpiryCopyWith<NearExpiry> get copyWith => _$NearExpiryCopyWithImpl<NearExpiry>(this as NearExpiry, _$identity);

  /// Serializes this NearExpiry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NearExpiry&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.days, days) || other.days == days)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.totals, totals) || other.totals == totals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,days,godownId,const DeepCollectionEquality().hash(rows),totals);

@override
String toString() {
  return 'NearExpiry(asOf: $asOf, days: $days, godownId: $godownId, rows: $rows, totals: $totals)';
}


}

/// @nodoc
abstract mixin class $NearExpiryCopyWith<$Res>  {
  factory $NearExpiryCopyWith(NearExpiry value, $Res Function(NearExpiry) _then) = _$NearExpiryCopyWithImpl;
@useResult
$Res call({
 String? asOf, int? days, String? godownId, List<NearExpiryRow>? rows, NearExpiryTotals? totals
});


$NearExpiryTotalsCopyWith<$Res>? get totals;

}
/// @nodoc
class _$NearExpiryCopyWithImpl<$Res>
    implements $NearExpiryCopyWith<$Res> {
  _$NearExpiryCopyWithImpl(this._self, this._then);

  final NearExpiry _self;
  final $Res Function(NearExpiry) _then;

/// Create a copy of NearExpiry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asOf = freezed,Object? days = freezed,Object? godownId = freezed,Object? rows = freezed,Object? totals = freezed,}) {
  return _then(_self.copyWith(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<NearExpiryRow>?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as NearExpiryTotals?,
  ));
}
/// Create a copy of NearExpiry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NearExpiryTotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
    return null;
  }

  return $NearExpiryTotalsCopyWith<$Res>(_self.totals!, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [NearExpiry].
extension NearExpiryPatterns on NearExpiry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NearExpiry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NearExpiry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NearExpiry value)  $default,){
final _that = this;
switch (_that) {
case _NearExpiry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NearExpiry value)?  $default,){
final _that = this;
switch (_that) {
case _NearExpiry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? asOf,  int? days,  String? godownId,  List<NearExpiryRow>? rows,  NearExpiryTotals? totals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NearExpiry() when $default != null:
return $default(_that.asOf,_that.days,_that.godownId,_that.rows,_that.totals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? asOf,  int? days,  String? godownId,  List<NearExpiryRow>? rows,  NearExpiryTotals? totals)  $default,) {final _that = this;
switch (_that) {
case _NearExpiry():
return $default(_that.asOf,_that.days,_that.godownId,_that.rows,_that.totals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? asOf,  int? days,  String? godownId,  List<NearExpiryRow>? rows,  NearExpiryTotals? totals)?  $default,) {final _that = this;
switch (_that) {
case _NearExpiry() when $default != null:
return $default(_that.asOf,_that.days,_that.godownId,_that.rows,_that.totals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NearExpiry implements NearExpiry {
  const _NearExpiry({this.asOf, this.days, this.godownId, final  List<NearExpiryRow>? rows, this.totals}): _rows = rows;
  factory _NearExpiry.fromJson(Map<String, dynamic> json) => _$NearExpiryFromJson(json);

@override final  String? asOf;
/// the window: batches expiring within this many days of <code>asOf</code> are near expiry
@override final  int? days;
@override final  String? godownId;
 final  List<NearExpiryRow>? _rows;
@override List<NearExpiryRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  NearExpiryTotals? totals;

/// Create a copy of NearExpiry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NearExpiryCopyWith<_NearExpiry> get copyWith => __$NearExpiryCopyWithImpl<_NearExpiry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NearExpiryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NearExpiry&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.days, days) || other.days == days)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.totals, totals) || other.totals == totals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,asOf,days,godownId,const DeepCollectionEquality().hash(_rows),totals);

@override
String toString() {
  return 'NearExpiry(asOf: $asOf, days: $days, godownId: $godownId, rows: $rows, totals: $totals)';
}


}

/// @nodoc
abstract mixin class _$NearExpiryCopyWith<$Res> implements $NearExpiryCopyWith<$Res> {
  factory _$NearExpiryCopyWith(_NearExpiry value, $Res Function(_NearExpiry) _then) = __$NearExpiryCopyWithImpl;
@override @useResult
$Res call({
 String? asOf, int? days, String? godownId, List<NearExpiryRow>? rows, NearExpiryTotals? totals
});


@override $NearExpiryTotalsCopyWith<$Res>? get totals;

}
/// @nodoc
class __$NearExpiryCopyWithImpl<$Res>
    implements _$NearExpiryCopyWith<$Res> {
  __$NearExpiryCopyWithImpl(this._self, this._then);

  final _NearExpiry _self;
  final $Res Function(_NearExpiry) _then;

/// Create a copy of NearExpiry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asOf = freezed,Object? days = freezed,Object? godownId = freezed,Object? rows = freezed,Object? totals = freezed,}) {
  return _then(_NearExpiry(
asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<NearExpiryRow>?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as NearExpiryTotals?,
  ));
}

/// Create a copy of NearExpiry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NearExpiryTotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
    return null;
  }

  return $NearExpiryTotalsCopyWith<$Res>(_self.totals!, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}

// dart format on
