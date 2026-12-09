// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'row_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RowView {

 List<RowError>? get errors;/// the record a committed row created
 String? get resourceId; int? get rowNumber; Map<String, String>? get values;
/// Create a copy of RowView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RowViewCopyWith<RowView> get copyWith => _$RowViewCopyWithImpl<RowView>(this as RowView, _$identity);

  /// Serializes this RowView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RowView&&const DeepCollectionEquality().equals(other.errors, errors)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.rowNumber, rowNumber) || other.rowNumber == rowNumber)&&const DeepCollectionEquality().equals(other.values, values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(errors),resourceId,rowNumber,const DeepCollectionEquality().hash(values));

@override
String toString() {
  return 'RowView(errors: $errors, resourceId: $resourceId, rowNumber: $rowNumber, values: $values)';
}


}

/// @nodoc
abstract mixin class $RowViewCopyWith<$Res>  {
  factory $RowViewCopyWith(RowView value, $Res Function(RowView) _then) = _$RowViewCopyWithImpl;
@useResult
$Res call({
 List<RowError>? errors, String? resourceId, int? rowNumber, Map<String, String>? values
});




}
/// @nodoc
class _$RowViewCopyWithImpl<$Res>
    implements $RowViewCopyWith<$Res> {
  _$RowViewCopyWithImpl(this._self, this._then);

  final RowView _self;
  final $Res Function(RowView) _then;

/// Create a copy of RowView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? errors = freezed,Object? resourceId = freezed,Object? rowNumber = freezed,Object? values = freezed,}) {
  return _then(_self.copyWith(
errors: freezed == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<RowError>?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as String?,rowNumber: freezed == rowNumber ? _self.rowNumber : rowNumber // ignore: cast_nullable_to_non_nullable
as int?,values: freezed == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [RowView].
extension RowViewPatterns on RowView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RowView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RowView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RowView value)  $default,){
final _that = this;
switch (_that) {
case _RowView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RowView value)?  $default,){
final _that = this;
switch (_that) {
case _RowView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<RowError>? errors,  String? resourceId,  int? rowNumber,  Map<String, String>? values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RowView() when $default != null:
return $default(_that.errors,_that.resourceId,_that.rowNumber,_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<RowError>? errors,  String? resourceId,  int? rowNumber,  Map<String, String>? values)  $default,) {final _that = this;
switch (_that) {
case _RowView():
return $default(_that.errors,_that.resourceId,_that.rowNumber,_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<RowError>? errors,  String? resourceId,  int? rowNumber,  Map<String, String>? values)?  $default,) {final _that = this;
switch (_that) {
case _RowView() when $default != null:
return $default(_that.errors,_that.resourceId,_that.rowNumber,_that.values);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RowView implements RowView {
  const _RowView({final  List<RowError>? errors, this.resourceId, this.rowNumber, final  Map<String, String>? values}): _errors = errors,_values = values;
  factory _RowView.fromJson(Map<String, dynamic> json) => _$RowViewFromJson(json);

 final  List<RowError>? _errors;
@override List<RowError>? get errors {
  final value = _errors;
  if (value == null) return null;
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// the record a committed row created
@override final  String? resourceId;
@override final  int? rowNumber;
 final  Map<String, String>? _values;
@override Map<String, String>? get values {
  final value = _values;
  if (value == null) return null;
  if (_values is EqualUnmodifiableMapView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of RowView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RowViewCopyWith<_RowView> get copyWith => __$RowViewCopyWithImpl<_RowView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RowViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RowView&&const DeepCollectionEquality().equals(other._errors, _errors)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.rowNumber, rowNumber) || other.rowNumber == rowNumber)&&const DeepCollectionEquality().equals(other._values, _values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_errors),resourceId,rowNumber,const DeepCollectionEquality().hash(_values));

@override
String toString() {
  return 'RowView(errors: $errors, resourceId: $resourceId, rowNumber: $rowNumber, values: $values)';
}


}

/// @nodoc
abstract mixin class _$RowViewCopyWith<$Res> implements $RowViewCopyWith<$Res> {
  factory _$RowViewCopyWith(_RowView value, $Res Function(_RowView) _then) = __$RowViewCopyWithImpl;
@override @useResult
$Res call({
 List<RowError>? errors, String? resourceId, int? rowNumber, Map<String, String>? values
});




}
/// @nodoc
class __$RowViewCopyWithImpl<$Res>
    implements _$RowViewCopyWith<$Res> {
  __$RowViewCopyWithImpl(this._self, this._then);

  final _RowView _self;
  final $Res Function(_RowView) _then;

/// Create a copy of RowView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? errors = freezed,Object? resourceId = freezed,Object? rowNumber = freezed,Object? values = freezed,}) {
  return _then(_RowView(
errors: freezed == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<RowError>?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as String?,rowNumber: freezed == rowNumber ? _self.rowNumber : rowNumber // ignore: cast_nullable_to_non_nullable
as int?,values: freezed == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}


}

// dart format on
