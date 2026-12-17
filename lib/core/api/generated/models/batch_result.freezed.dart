// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'batch_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BatchResult {

 DateTime? get receivedAt; List<CommandResult>? get results;
/// Create a copy of BatchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchResultCopyWith<BatchResult> get copyWith => _$BatchResultCopyWithImpl<BatchResult>(this as BatchResult, _$identity);

  /// Serializes this BatchResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchResult&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&const DeepCollectionEquality().equals(other.results, results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,receivedAt,const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'BatchResult(receivedAt: $receivedAt, results: $results)';
}


}

/// @nodoc
abstract mixin class $BatchResultCopyWith<$Res>  {
  factory $BatchResultCopyWith(BatchResult value, $Res Function(BatchResult) _then) = _$BatchResultCopyWithImpl;
@useResult
$Res call({
 DateTime? receivedAt, List<CommandResult>? results
});




}
/// @nodoc
class _$BatchResultCopyWithImpl<$Res>
    implements $BatchResultCopyWith<$Res> {
  _$BatchResultCopyWithImpl(this._self, this._then);

  final BatchResult _self;
  final $Res Function(BatchResult) _then;

/// Create a copy of BatchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? receivedAt = freezed,Object? results = freezed,}) {
  return _then(_self.copyWith(
receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,results: freezed == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<CommandResult>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchResult].
extension BatchResultPatterns on BatchResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchResult value)  $default,){
final _that = this;
switch (_that) {
case _BatchResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchResult value)?  $default,){
final _that = this;
switch (_that) {
case _BatchResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? receivedAt,  List<CommandResult>? results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchResult() when $default != null:
return $default(_that.receivedAt,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? receivedAt,  List<CommandResult>? results)  $default,) {final _that = this;
switch (_that) {
case _BatchResult():
return $default(_that.receivedAt,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? receivedAt,  List<CommandResult>? results)?  $default,) {final _that = this;
switch (_that) {
case _BatchResult() when $default != null:
return $default(_that.receivedAt,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatchResult implements BatchResult {
  const _BatchResult({this.receivedAt, final  List<CommandResult>? results}): _results = results;
  factory _BatchResult.fromJson(Map<String, dynamic> json) => _$BatchResultFromJson(json);

@override final  DateTime? receivedAt;
 final  List<CommandResult>? _results;
@override List<CommandResult>? get results {
  final value = _results;
  if (value == null) return null;
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of BatchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchResultCopyWith<_BatchResult> get copyWith => __$BatchResultCopyWithImpl<_BatchResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatchResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchResult&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&const DeepCollectionEquality().equals(other._results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,receivedAt,const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'BatchResult(receivedAt: $receivedAt, results: $results)';
}


}

/// @nodoc
abstract mixin class _$BatchResultCopyWith<$Res> implements $BatchResultCopyWith<$Res> {
  factory _$BatchResultCopyWith(_BatchResult value, $Res Function(_BatchResult) _then) = __$BatchResultCopyWithImpl;
@override @useResult
$Res call({
 DateTime? receivedAt, List<CommandResult>? results
});




}
/// @nodoc
class __$BatchResultCopyWithImpl<$Res>
    implements _$BatchResultCopyWith<$Res> {
  __$BatchResultCopyWithImpl(this._self, this._then);

  final _BatchResult _self;
  final $Res Function(_BatchResult) _then;

/// Create a copy of BatchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? receivedAt = freezed,Object? results = freezed,}) {
  return _then(_BatchResult(
receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,results: freezed == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<CommandResult>?,
  ));
}


}

// dart format on
