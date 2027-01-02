// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'problem.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Problem {

/// Stable machine-readable error code (ErrorCode)
 String? get code;/// Echo of X-Correlation-Id
 String? get correlationId; String? get detail;/// Per-field validation failures (422 VALIDATION_FAILED only)
 List<Errors>? get errors; String? get instance;/// Newest published app build (426 APP_UPDATE_REQUIRED only)
 int? get latestBuild;/// Oldest app build still served (426 APP_UPDATE_REQUIRED only)
 int? get minSupportedBuild; int? get status;/// Where to update the app, if configured (426 APP_UPDATE_REQUIRED only)
 String? get storeUrl; DateTime? get timestamp; String? get title; String? get type;
/// Create a copy of Problem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProblemCopyWith<Problem> get copyWith => _$ProblemCopyWithImpl<Problem>(this as Problem, _$identity);

  /// Serializes this Problem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Problem&&(identical(other.code, code) || other.code == code)&&(identical(other.correlationId, correlationId) || other.correlationId == correlationId)&&(identical(other.detail, detail) || other.detail == detail)&&const DeepCollectionEquality().equals(other.errors, errors)&&(identical(other.instance, instance) || other.instance == instance)&&(identical(other.latestBuild, latestBuild) || other.latestBuild == latestBuild)&&(identical(other.minSupportedBuild, minSupportedBuild) || other.minSupportedBuild == minSupportedBuild)&&(identical(other.status, status) || other.status == status)&&(identical(other.storeUrl, storeUrl) || other.storeUrl == storeUrl)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,correlationId,detail,const DeepCollectionEquality().hash(errors),instance,latestBuild,minSupportedBuild,status,storeUrl,timestamp,title,type);

@override
String toString() {
  return 'Problem(code: $code, correlationId: $correlationId, detail: $detail, errors: $errors, instance: $instance, latestBuild: $latestBuild, minSupportedBuild: $minSupportedBuild, status: $status, storeUrl: $storeUrl, timestamp: $timestamp, title: $title, type: $type)';
}


}

/// @nodoc
abstract mixin class $ProblemCopyWith<$Res>  {
  factory $ProblemCopyWith(Problem value, $Res Function(Problem) _then) = _$ProblemCopyWithImpl;
@useResult
$Res call({
 String? code, String? correlationId, String? detail, List<Errors>? errors, String? instance, int? latestBuild, int? minSupportedBuild, int? status, String? storeUrl, DateTime? timestamp, String? title, String? type
});




}
/// @nodoc
class _$ProblemCopyWithImpl<$Res>
    implements $ProblemCopyWith<$Res> {
  _$ProblemCopyWithImpl(this._self, this._then);

  final Problem _self;
  final $Res Function(Problem) _then;

/// Create a copy of Problem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? correlationId = freezed,Object? detail = freezed,Object? errors = freezed,Object? instance = freezed,Object? latestBuild = freezed,Object? minSupportedBuild = freezed,Object? status = freezed,Object? storeUrl = freezed,Object? timestamp = freezed,Object? title = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,correlationId: freezed == correlationId ? _self.correlationId : correlationId // ignore: cast_nullable_to_non_nullable
as String?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,errors: freezed == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<Errors>?,instance: freezed == instance ? _self.instance : instance // ignore: cast_nullable_to_non_nullable
as String?,latestBuild: freezed == latestBuild ? _self.latestBuild : latestBuild // ignore: cast_nullable_to_non_nullable
as int?,minSupportedBuild: freezed == minSupportedBuild ? _self.minSupportedBuild : minSupportedBuild // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,storeUrl: freezed == storeUrl ? _self.storeUrl : storeUrl // ignore: cast_nullable_to_non_nullable
as String?,timestamp: freezed == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Problem].
extension ProblemPatterns on Problem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Problem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Problem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Problem value)  $default,){
final _that = this;
switch (_that) {
case _Problem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Problem value)?  $default,){
final _that = this;
switch (_that) {
case _Problem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? code,  String? correlationId,  String? detail,  List<Errors>? errors,  String? instance,  int? latestBuild,  int? minSupportedBuild,  int? status,  String? storeUrl,  DateTime? timestamp,  String? title,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Problem() when $default != null:
return $default(_that.code,_that.correlationId,_that.detail,_that.errors,_that.instance,_that.latestBuild,_that.minSupportedBuild,_that.status,_that.storeUrl,_that.timestamp,_that.title,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? code,  String? correlationId,  String? detail,  List<Errors>? errors,  String? instance,  int? latestBuild,  int? minSupportedBuild,  int? status,  String? storeUrl,  DateTime? timestamp,  String? title,  String? type)  $default,) {final _that = this;
switch (_that) {
case _Problem():
return $default(_that.code,_that.correlationId,_that.detail,_that.errors,_that.instance,_that.latestBuild,_that.minSupportedBuild,_that.status,_that.storeUrl,_that.timestamp,_that.title,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? code,  String? correlationId,  String? detail,  List<Errors>? errors,  String? instance,  int? latestBuild,  int? minSupportedBuild,  int? status,  String? storeUrl,  DateTime? timestamp,  String? title,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _Problem() when $default != null:
return $default(_that.code,_that.correlationId,_that.detail,_that.errors,_that.instance,_that.latestBuild,_that.minSupportedBuild,_that.status,_that.storeUrl,_that.timestamp,_that.title,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Problem implements Problem {
  const _Problem({this.code, this.correlationId, this.detail, final  List<Errors>? errors, this.instance, this.latestBuild, this.minSupportedBuild, this.status, this.storeUrl, this.timestamp, this.title, this.type}): _errors = errors;
  factory _Problem.fromJson(Map<String, dynamic> json) => _$ProblemFromJson(json);

/// Stable machine-readable error code (ErrorCode)
@override final  String? code;
/// Echo of X-Correlation-Id
@override final  String? correlationId;
@override final  String? detail;
/// Per-field validation failures (422 VALIDATION_FAILED only)
 final  List<Errors>? _errors;
/// Per-field validation failures (422 VALIDATION_FAILED only)
@override List<Errors>? get errors {
  final value = _errors;
  if (value == null) return null;
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? instance;
/// Newest published app build (426 APP_UPDATE_REQUIRED only)
@override final  int? latestBuild;
/// Oldest app build still served (426 APP_UPDATE_REQUIRED only)
@override final  int? minSupportedBuild;
@override final  int? status;
/// Where to update the app, if configured (426 APP_UPDATE_REQUIRED only)
@override final  String? storeUrl;
@override final  DateTime? timestamp;
@override final  String? title;
@override final  String? type;

/// Create a copy of Problem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProblemCopyWith<_Problem> get copyWith => __$ProblemCopyWithImpl<_Problem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProblemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Problem&&(identical(other.code, code) || other.code == code)&&(identical(other.correlationId, correlationId) || other.correlationId == correlationId)&&(identical(other.detail, detail) || other.detail == detail)&&const DeepCollectionEquality().equals(other._errors, _errors)&&(identical(other.instance, instance) || other.instance == instance)&&(identical(other.latestBuild, latestBuild) || other.latestBuild == latestBuild)&&(identical(other.minSupportedBuild, minSupportedBuild) || other.minSupportedBuild == minSupportedBuild)&&(identical(other.status, status) || other.status == status)&&(identical(other.storeUrl, storeUrl) || other.storeUrl == storeUrl)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,correlationId,detail,const DeepCollectionEquality().hash(_errors),instance,latestBuild,minSupportedBuild,status,storeUrl,timestamp,title,type);

@override
String toString() {
  return 'Problem(code: $code, correlationId: $correlationId, detail: $detail, errors: $errors, instance: $instance, latestBuild: $latestBuild, minSupportedBuild: $minSupportedBuild, status: $status, storeUrl: $storeUrl, timestamp: $timestamp, title: $title, type: $type)';
}


}

/// @nodoc
abstract mixin class _$ProblemCopyWith<$Res> implements $ProblemCopyWith<$Res> {
  factory _$ProblemCopyWith(_Problem value, $Res Function(_Problem) _then) = __$ProblemCopyWithImpl;
@override @useResult
$Res call({
 String? code, String? correlationId, String? detail, List<Errors>? errors, String? instance, int? latestBuild, int? minSupportedBuild, int? status, String? storeUrl, DateTime? timestamp, String? title, String? type
});




}
/// @nodoc
class __$ProblemCopyWithImpl<$Res>
    implements _$ProblemCopyWith<$Res> {
  __$ProblemCopyWithImpl(this._self, this._then);

  final _Problem _self;
  final $Res Function(_Problem) _then;

/// Create a copy of Problem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? correlationId = freezed,Object? detail = freezed,Object? errors = freezed,Object? instance = freezed,Object? latestBuild = freezed,Object? minSupportedBuild = freezed,Object? status = freezed,Object? storeUrl = freezed,Object? timestamp = freezed,Object? title = freezed,Object? type = freezed,}) {
  return _then(_Problem(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,correlationId: freezed == correlationId ? _self.correlationId : correlationId // ignore: cast_nullable_to_non_nullable
as String?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,errors: freezed == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<Errors>?,instance: freezed == instance ? _self.instance : instance // ignore: cast_nullable_to_non_nullable
as String?,latestBuild: freezed == latestBuild ? _self.latestBuild : latestBuild // ignore: cast_nullable_to_non_nullable
as int?,minSupportedBuild: freezed == minSupportedBuild ? _self.minSupportedBuild : minSupportedBuild // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,storeUrl: freezed == storeUrl ? _self.storeUrl : storeUrl // ignore: cast_nullable_to_non_nullable
as String?,timestamp: freezed == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
