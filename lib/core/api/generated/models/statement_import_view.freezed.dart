// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statement_import_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatementImportView {

 String? get bankAccountId; ImportView? get importJob;/// <code>null</code> until committed
 ImportResult? get result;/// <code>null</code> until committed
 int? get skippedRows;
/// Create a copy of StatementImportView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatementImportViewCopyWith<StatementImportView> get copyWith => _$StatementImportViewCopyWithImpl<StatementImportView>(this as StatementImportView, _$identity);

  /// Serializes this StatementImportView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementImportView&&(identical(other.bankAccountId, bankAccountId) || other.bankAccountId == bankAccountId)&&(identical(other.importJob, importJob) || other.importJob == importJob)&&(identical(other.result, result) || other.result == result)&&(identical(other.skippedRows, skippedRows) || other.skippedRows == skippedRows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bankAccountId,importJob,result,skippedRows);

@override
String toString() {
  return 'StatementImportView(bankAccountId: $bankAccountId, importJob: $importJob, result: $result, skippedRows: $skippedRows)';
}


}

/// @nodoc
abstract mixin class $StatementImportViewCopyWith<$Res>  {
  factory $StatementImportViewCopyWith(StatementImportView value, $Res Function(StatementImportView) _then) = _$StatementImportViewCopyWithImpl;
@useResult
$Res call({
 String? bankAccountId, ImportView? importJob, ImportResult? result, int? skippedRows
});


$ImportViewCopyWith<$Res>? get importJob;$ImportResultCopyWith<$Res>? get result;

}
/// @nodoc
class _$StatementImportViewCopyWithImpl<$Res>
    implements $StatementImportViewCopyWith<$Res> {
  _$StatementImportViewCopyWithImpl(this._self, this._then);

  final StatementImportView _self;
  final $Res Function(StatementImportView) _then;

/// Create a copy of StatementImportView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bankAccountId = freezed,Object? importJob = freezed,Object? result = freezed,Object? skippedRows = freezed,}) {
  return _then(_self.copyWith(
bankAccountId: freezed == bankAccountId ? _self.bankAccountId : bankAccountId // ignore: cast_nullable_to_non_nullable
as String?,importJob: freezed == importJob ? _self.importJob : importJob // ignore: cast_nullable_to_non_nullable
as ImportView?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ImportResult?,skippedRows: freezed == skippedRows ? _self.skippedRows : skippedRows // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of StatementImportView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportViewCopyWith<$Res>? get importJob {
    if (_self.importJob == null) {
    return null;
  }

  return $ImportViewCopyWith<$Res>(_self.importJob!, (value) {
    return _then(_self.copyWith(importJob: value));
  });
}/// Create a copy of StatementImportView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $ImportResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatementImportView].
extension StatementImportViewPatterns on StatementImportView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatementImportView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatementImportView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatementImportView value)  $default,){
final _that = this;
switch (_that) {
case _StatementImportView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatementImportView value)?  $default,){
final _that = this;
switch (_that) {
case _StatementImportView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? bankAccountId,  ImportView? importJob,  ImportResult? result,  int? skippedRows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatementImportView() when $default != null:
return $default(_that.bankAccountId,_that.importJob,_that.result,_that.skippedRows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? bankAccountId,  ImportView? importJob,  ImportResult? result,  int? skippedRows)  $default,) {final _that = this;
switch (_that) {
case _StatementImportView():
return $default(_that.bankAccountId,_that.importJob,_that.result,_that.skippedRows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? bankAccountId,  ImportView? importJob,  ImportResult? result,  int? skippedRows)?  $default,) {final _that = this;
switch (_that) {
case _StatementImportView() when $default != null:
return $default(_that.bankAccountId,_that.importJob,_that.result,_that.skippedRows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatementImportView implements StatementImportView {
  const _StatementImportView({this.bankAccountId, this.importJob, this.result, this.skippedRows});
  factory _StatementImportView.fromJson(Map<String, dynamic> json) => _$StatementImportViewFromJson(json);

@override final  String? bankAccountId;
@override final  ImportView? importJob;
/// <code>null</code> until committed
@override final  ImportResult? result;
/// <code>null</code> until committed
@override final  int? skippedRows;

/// Create a copy of StatementImportView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatementImportViewCopyWith<_StatementImportView> get copyWith => __$StatementImportViewCopyWithImpl<_StatementImportView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatementImportViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatementImportView&&(identical(other.bankAccountId, bankAccountId) || other.bankAccountId == bankAccountId)&&(identical(other.importJob, importJob) || other.importJob == importJob)&&(identical(other.result, result) || other.result == result)&&(identical(other.skippedRows, skippedRows) || other.skippedRows == skippedRows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bankAccountId,importJob,result,skippedRows);

@override
String toString() {
  return 'StatementImportView(bankAccountId: $bankAccountId, importJob: $importJob, result: $result, skippedRows: $skippedRows)';
}


}

/// @nodoc
abstract mixin class _$StatementImportViewCopyWith<$Res> implements $StatementImportViewCopyWith<$Res> {
  factory _$StatementImportViewCopyWith(_StatementImportView value, $Res Function(_StatementImportView) _then) = __$StatementImportViewCopyWithImpl;
@override @useResult
$Res call({
 String? bankAccountId, ImportView? importJob, ImportResult? result, int? skippedRows
});


@override $ImportViewCopyWith<$Res>? get importJob;@override $ImportResultCopyWith<$Res>? get result;

}
/// @nodoc
class __$StatementImportViewCopyWithImpl<$Res>
    implements _$StatementImportViewCopyWith<$Res> {
  __$StatementImportViewCopyWithImpl(this._self, this._then);

  final _StatementImportView _self;
  final $Res Function(_StatementImportView) _then;

/// Create a copy of StatementImportView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bankAccountId = freezed,Object? importJob = freezed,Object? result = freezed,Object? skippedRows = freezed,}) {
  return _then(_StatementImportView(
bankAccountId: freezed == bankAccountId ? _self.bankAccountId : bankAccountId // ignore: cast_nullable_to_non_nullable
as String?,importJob: freezed == importJob ? _self.importJob : importJob // ignore: cast_nullable_to_non_nullable
as ImportView?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ImportResult?,skippedRows: freezed == skippedRows ? _self.skippedRows : skippedRows // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of StatementImportView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportViewCopyWith<$Res>? get importJob {
    if (_self.importJob == null) {
    return null;
  }

  return $ImportViewCopyWith<$Res>(_self.importJob!, (value) {
    return _then(_self.copyWith(importJob: value));
  });
}/// Create a copy of StatementImportView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $ImportResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
