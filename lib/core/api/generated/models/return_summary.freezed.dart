// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnSummary {

 ReturnSummaryCreditNoteDecision? get creditNoteDecision; ReturnCustomerRef? get customer; ReturnDispatchRef? get dispatch; String? get godownId; String? get godownName; String? get id; DateTime? get inspectedAt; int? get lineCount; String? get number; DateTime? get receivedAt; ReturnSummaryStatus? get status; int? get version;
/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnSummaryCopyWith<ReturnSummary> get copyWith => _$ReturnSummaryCopyWithImpl<ReturnSummary>(this as ReturnSummary, _$identity);

  /// Serializes this ReturnSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnSummary&&(identical(other.creditNoteDecision, creditNoteDecision) || other.creditNoteDecision == creditNoteDecision)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.dispatch, dispatch) || other.dispatch == dispatch)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.id, id) || other.id == id)&&(identical(other.inspectedAt, inspectedAt) || other.inspectedAt == inspectedAt)&&(identical(other.lineCount, lineCount) || other.lineCount == lineCount)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,creditNoteDecision,customer,dispatch,godownId,godownName,id,inspectedAt,lineCount,number,receivedAt,status,version);

@override
String toString() {
  return 'ReturnSummary(creditNoteDecision: $creditNoteDecision, customer: $customer, dispatch: $dispatch, godownId: $godownId, godownName: $godownName, id: $id, inspectedAt: $inspectedAt, lineCount: $lineCount, number: $number, receivedAt: $receivedAt, status: $status, version: $version)';
}


}

/// @nodoc
abstract mixin class $ReturnSummaryCopyWith<$Res>  {
  factory $ReturnSummaryCopyWith(ReturnSummary value, $Res Function(ReturnSummary) _then) = _$ReturnSummaryCopyWithImpl;
@useResult
$Res call({
 ReturnSummaryCreditNoteDecision? creditNoteDecision, ReturnCustomerRef? customer, ReturnDispatchRef? dispatch, String? godownId, String? godownName, String? id, DateTime? inspectedAt, int? lineCount, String? number, DateTime? receivedAt, ReturnSummaryStatus? status, int? version
});


$ReturnCustomerRefCopyWith<$Res>? get customer;$ReturnDispatchRefCopyWith<$Res>? get dispatch;

}
/// @nodoc
class _$ReturnSummaryCopyWithImpl<$Res>
    implements $ReturnSummaryCopyWith<$Res> {
  _$ReturnSummaryCopyWithImpl(this._self, this._then);

  final ReturnSummary _self;
  final $Res Function(ReturnSummary) _then;

/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? creditNoteDecision = freezed,Object? customer = freezed,Object? dispatch = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? id = freezed,Object? inspectedAt = freezed,Object? lineCount = freezed,Object? number = freezed,Object? receivedAt = freezed,Object? status = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
creditNoteDecision: freezed == creditNoteDecision ? _self.creditNoteDecision : creditNoteDecision // ignore: cast_nullable_to_non_nullable
as ReturnSummaryCreditNoteDecision?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as ReturnCustomerRef?,dispatch: freezed == dispatch ? _self.dispatch : dispatch // ignore: cast_nullable_to_non_nullable
as ReturnDispatchRef?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,inspectedAt: freezed == inspectedAt ? _self.inspectedAt : inspectedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lineCount: freezed == lineCount ? _self.lineCount : lineCount // ignore: cast_nullable_to_non_nullable
as int?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReturnSummaryStatus?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReturnCustomerRefCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $ReturnCustomerRefCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReturnDispatchRefCopyWith<$Res>? get dispatch {
    if (_self.dispatch == null) {
    return null;
  }

  return $ReturnDispatchRefCopyWith<$Res>(_self.dispatch!, (value) {
    return _then(_self.copyWith(dispatch: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReturnSummary].
extension ReturnSummaryPatterns on ReturnSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnSummary value)  $default,){
final _that = this;
switch (_that) {
case _ReturnSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReturnSummaryCreditNoteDecision? creditNoteDecision,  ReturnCustomerRef? customer,  ReturnDispatchRef? dispatch,  String? godownId,  String? godownName,  String? id,  DateTime? inspectedAt,  int? lineCount,  String? number,  DateTime? receivedAt,  ReturnSummaryStatus? status,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnSummary() when $default != null:
return $default(_that.creditNoteDecision,_that.customer,_that.dispatch,_that.godownId,_that.godownName,_that.id,_that.inspectedAt,_that.lineCount,_that.number,_that.receivedAt,_that.status,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReturnSummaryCreditNoteDecision? creditNoteDecision,  ReturnCustomerRef? customer,  ReturnDispatchRef? dispatch,  String? godownId,  String? godownName,  String? id,  DateTime? inspectedAt,  int? lineCount,  String? number,  DateTime? receivedAt,  ReturnSummaryStatus? status,  int? version)  $default,) {final _that = this;
switch (_that) {
case _ReturnSummary():
return $default(_that.creditNoteDecision,_that.customer,_that.dispatch,_that.godownId,_that.godownName,_that.id,_that.inspectedAt,_that.lineCount,_that.number,_that.receivedAt,_that.status,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReturnSummaryCreditNoteDecision? creditNoteDecision,  ReturnCustomerRef? customer,  ReturnDispatchRef? dispatch,  String? godownId,  String? godownName,  String? id,  DateTime? inspectedAt,  int? lineCount,  String? number,  DateTime? receivedAt,  ReturnSummaryStatus? status,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _ReturnSummary() when $default != null:
return $default(_that.creditNoteDecision,_that.customer,_that.dispatch,_that.godownId,_that.godownName,_that.id,_that.inspectedAt,_that.lineCount,_that.number,_that.receivedAt,_that.status,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnSummary implements ReturnSummary {
  const _ReturnSummary({this.creditNoteDecision, this.customer, this.dispatch, this.godownId, this.godownName, this.id, this.inspectedAt, this.lineCount, this.number, this.receivedAt, this.status, this.version});
  factory _ReturnSummary.fromJson(Map<String, dynamic> json) => _$ReturnSummaryFromJson(json);

@override final  ReturnSummaryCreditNoteDecision? creditNoteDecision;
@override final  ReturnCustomerRef? customer;
@override final  ReturnDispatchRef? dispatch;
@override final  String? godownId;
@override final  String? godownName;
@override final  String? id;
@override final  DateTime? inspectedAt;
@override final  int? lineCount;
@override final  String? number;
@override final  DateTime? receivedAt;
@override final  ReturnSummaryStatus? status;
@override final  int? version;

/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnSummaryCopyWith<_ReturnSummary> get copyWith => __$ReturnSummaryCopyWithImpl<_ReturnSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnSummary&&(identical(other.creditNoteDecision, creditNoteDecision) || other.creditNoteDecision == creditNoteDecision)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.dispatch, dispatch) || other.dispatch == dispatch)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&(identical(other.id, id) || other.id == id)&&(identical(other.inspectedAt, inspectedAt) || other.inspectedAt == inspectedAt)&&(identical(other.lineCount, lineCount) || other.lineCount == lineCount)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,creditNoteDecision,customer,dispatch,godownId,godownName,id,inspectedAt,lineCount,number,receivedAt,status,version);

@override
String toString() {
  return 'ReturnSummary(creditNoteDecision: $creditNoteDecision, customer: $customer, dispatch: $dispatch, godownId: $godownId, godownName: $godownName, id: $id, inspectedAt: $inspectedAt, lineCount: $lineCount, number: $number, receivedAt: $receivedAt, status: $status, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ReturnSummaryCopyWith<$Res> implements $ReturnSummaryCopyWith<$Res> {
  factory _$ReturnSummaryCopyWith(_ReturnSummary value, $Res Function(_ReturnSummary) _then) = __$ReturnSummaryCopyWithImpl;
@override @useResult
$Res call({
 ReturnSummaryCreditNoteDecision? creditNoteDecision, ReturnCustomerRef? customer, ReturnDispatchRef? dispatch, String? godownId, String? godownName, String? id, DateTime? inspectedAt, int? lineCount, String? number, DateTime? receivedAt, ReturnSummaryStatus? status, int? version
});


@override $ReturnCustomerRefCopyWith<$Res>? get customer;@override $ReturnDispatchRefCopyWith<$Res>? get dispatch;

}
/// @nodoc
class __$ReturnSummaryCopyWithImpl<$Res>
    implements _$ReturnSummaryCopyWith<$Res> {
  __$ReturnSummaryCopyWithImpl(this._self, this._then);

  final _ReturnSummary _self;
  final $Res Function(_ReturnSummary) _then;

/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? creditNoteDecision = freezed,Object? customer = freezed,Object? dispatch = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? id = freezed,Object? inspectedAt = freezed,Object? lineCount = freezed,Object? number = freezed,Object? receivedAt = freezed,Object? status = freezed,Object? version = freezed,}) {
  return _then(_ReturnSummary(
creditNoteDecision: freezed == creditNoteDecision ? _self.creditNoteDecision : creditNoteDecision // ignore: cast_nullable_to_non_nullable
as ReturnSummaryCreditNoteDecision?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as ReturnCustomerRef?,dispatch: freezed == dispatch ? _self.dispatch : dispatch // ignore: cast_nullable_to_non_nullable
as ReturnDispatchRef?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,inspectedAt: freezed == inspectedAt ? _self.inspectedAt : inspectedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lineCount: freezed == lineCount ? _self.lineCount : lineCount // ignore: cast_nullable_to_non_nullable
as int?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReturnSummaryStatus?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReturnCustomerRefCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $ReturnCustomerRefCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReturnDispatchRefCopyWith<$Res>? get dispatch {
    if (_self.dispatch == null) {
    return null;
  }

  return $ReturnDispatchRefCopyWith<$Res>(_self.dispatch!, (value) {
    return _then(_self.copyWith(dispatch: value));
  });
}
}

// dart format on
