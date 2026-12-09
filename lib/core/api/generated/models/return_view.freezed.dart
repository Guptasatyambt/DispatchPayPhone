// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnView {

 ReturnViewCreditNoteDecision? get creditNoteDecision; ReturnCustomerRef? get customer; ReturnDispatchRef? get dispatch; String? get godownId; String? get godownName; List<AuditSummary>? get history; String? get id; DateTime? get inspectedAt; String? get inspectedByMembershipId; String? get inspectionNote; List<ReturnLineView>? get lines; String? get note; String? get number; DateTime? get receivedAt; String? get receivedByMembershipId; ReturnViewStatus? get status; DateTime? get updatedAt; int? get version;
/// Create a copy of ReturnView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnViewCopyWith<ReturnView> get copyWith => _$ReturnViewCopyWithImpl<ReturnView>(this as ReturnView, _$identity);

  /// Serializes this ReturnView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnView&&(identical(other.creditNoteDecision, creditNoteDecision) || other.creditNoteDecision == creditNoteDecision)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.dispatch, dispatch) || other.dispatch == dispatch)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&const DeepCollectionEquality().equals(other.history, history)&&(identical(other.id, id) || other.id == id)&&(identical(other.inspectedAt, inspectedAt) || other.inspectedAt == inspectedAt)&&(identical(other.inspectedByMembershipId, inspectedByMembershipId) || other.inspectedByMembershipId == inspectedByMembershipId)&&(identical(other.inspectionNote, inspectionNote) || other.inspectionNote == inspectionNote)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.receivedByMembershipId, receivedByMembershipId) || other.receivedByMembershipId == receivedByMembershipId)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,creditNoteDecision,customer,dispatch,godownId,godownName,const DeepCollectionEquality().hash(history),id,inspectedAt,inspectedByMembershipId,inspectionNote,const DeepCollectionEquality().hash(lines),note,number,receivedAt,receivedByMembershipId,status,updatedAt,version);

@override
String toString() {
  return 'ReturnView(creditNoteDecision: $creditNoteDecision, customer: $customer, dispatch: $dispatch, godownId: $godownId, godownName: $godownName, history: $history, id: $id, inspectedAt: $inspectedAt, inspectedByMembershipId: $inspectedByMembershipId, inspectionNote: $inspectionNote, lines: $lines, note: $note, number: $number, receivedAt: $receivedAt, receivedByMembershipId: $receivedByMembershipId, status: $status, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class $ReturnViewCopyWith<$Res>  {
  factory $ReturnViewCopyWith(ReturnView value, $Res Function(ReturnView) _then) = _$ReturnViewCopyWithImpl;
@useResult
$Res call({
 ReturnViewCreditNoteDecision? creditNoteDecision, ReturnCustomerRef? customer, ReturnDispatchRef? dispatch, String? godownId, String? godownName, List<AuditSummary>? history, String? id, DateTime? inspectedAt, String? inspectedByMembershipId, String? inspectionNote, List<ReturnLineView>? lines, String? note, String? number, DateTime? receivedAt, String? receivedByMembershipId, ReturnViewStatus? status, DateTime? updatedAt, int? version
});


$ReturnCustomerRefCopyWith<$Res>? get customer;$ReturnDispatchRefCopyWith<$Res>? get dispatch;

}
/// @nodoc
class _$ReturnViewCopyWithImpl<$Res>
    implements $ReturnViewCopyWith<$Res> {
  _$ReturnViewCopyWithImpl(this._self, this._then);

  final ReturnView _self;
  final $Res Function(ReturnView) _then;

/// Create a copy of ReturnView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? creditNoteDecision = freezed,Object? customer = freezed,Object? dispatch = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? history = freezed,Object? id = freezed,Object? inspectedAt = freezed,Object? inspectedByMembershipId = freezed,Object? inspectionNote = freezed,Object? lines = freezed,Object? note = freezed,Object? number = freezed,Object? receivedAt = freezed,Object? receivedByMembershipId = freezed,Object? status = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_self.copyWith(
creditNoteDecision: freezed == creditNoteDecision ? _self.creditNoteDecision : creditNoteDecision // ignore: cast_nullable_to_non_nullable
as ReturnViewCreditNoteDecision?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as ReturnCustomerRef?,dispatch: freezed == dispatch ? _self.dispatch : dispatch // ignore: cast_nullable_to_non_nullable
as ReturnDispatchRef?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,history: freezed == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<AuditSummary>?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,inspectedAt: freezed == inspectedAt ? _self.inspectedAt : inspectedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,inspectedByMembershipId: freezed == inspectedByMembershipId ? _self.inspectedByMembershipId : inspectedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,inspectionNote: freezed == inspectionNote ? _self.inspectionNote : inspectionNote // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<ReturnLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,receivedByMembershipId: freezed == receivedByMembershipId ? _self.receivedByMembershipId : receivedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReturnViewStatus?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ReturnView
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
}/// Create a copy of ReturnView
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


/// Adds pattern-matching-related methods to [ReturnView].
extension ReturnViewPatterns on ReturnView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnView value)  $default,){
final _that = this;
switch (_that) {
case _ReturnView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnView value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReturnViewCreditNoteDecision? creditNoteDecision,  ReturnCustomerRef? customer,  ReturnDispatchRef? dispatch,  String? godownId,  String? godownName,  List<AuditSummary>? history,  String? id,  DateTime? inspectedAt,  String? inspectedByMembershipId,  String? inspectionNote,  List<ReturnLineView>? lines,  String? note,  String? number,  DateTime? receivedAt,  String? receivedByMembershipId,  ReturnViewStatus? status,  DateTime? updatedAt,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnView() when $default != null:
return $default(_that.creditNoteDecision,_that.customer,_that.dispatch,_that.godownId,_that.godownName,_that.history,_that.id,_that.inspectedAt,_that.inspectedByMembershipId,_that.inspectionNote,_that.lines,_that.note,_that.number,_that.receivedAt,_that.receivedByMembershipId,_that.status,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReturnViewCreditNoteDecision? creditNoteDecision,  ReturnCustomerRef? customer,  ReturnDispatchRef? dispatch,  String? godownId,  String? godownName,  List<AuditSummary>? history,  String? id,  DateTime? inspectedAt,  String? inspectedByMembershipId,  String? inspectionNote,  List<ReturnLineView>? lines,  String? note,  String? number,  DateTime? receivedAt,  String? receivedByMembershipId,  ReturnViewStatus? status,  DateTime? updatedAt,  int? version)  $default,) {final _that = this;
switch (_that) {
case _ReturnView():
return $default(_that.creditNoteDecision,_that.customer,_that.dispatch,_that.godownId,_that.godownName,_that.history,_that.id,_that.inspectedAt,_that.inspectedByMembershipId,_that.inspectionNote,_that.lines,_that.note,_that.number,_that.receivedAt,_that.receivedByMembershipId,_that.status,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReturnViewCreditNoteDecision? creditNoteDecision,  ReturnCustomerRef? customer,  ReturnDispatchRef? dispatch,  String? godownId,  String? godownName,  List<AuditSummary>? history,  String? id,  DateTime? inspectedAt,  String? inspectedByMembershipId,  String? inspectionNote,  List<ReturnLineView>? lines,  String? note,  String? number,  DateTime? receivedAt,  String? receivedByMembershipId,  ReturnViewStatus? status,  DateTime? updatedAt,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _ReturnView() when $default != null:
return $default(_that.creditNoteDecision,_that.customer,_that.dispatch,_that.godownId,_that.godownName,_that.history,_that.id,_that.inspectedAt,_that.inspectedByMembershipId,_that.inspectionNote,_that.lines,_that.note,_that.number,_that.receivedAt,_that.receivedByMembershipId,_that.status,_that.updatedAt,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnView implements ReturnView {
  const _ReturnView({this.creditNoteDecision, this.customer, this.dispatch, this.godownId, this.godownName, final  List<AuditSummary>? history, this.id, this.inspectedAt, this.inspectedByMembershipId, this.inspectionNote, final  List<ReturnLineView>? lines, this.note, this.number, this.receivedAt, this.receivedByMembershipId, this.status, this.updatedAt, this.version}): _history = history,_lines = lines;
  factory _ReturnView.fromJson(Map<String, dynamic> json) => _$ReturnViewFromJson(json);

@override final  ReturnViewCreditNoteDecision? creditNoteDecision;
@override final  ReturnCustomerRef? customer;
@override final  ReturnDispatchRef? dispatch;
@override final  String? godownId;
@override final  String? godownName;
 final  List<AuditSummary>? _history;
@override List<AuditSummary>? get history {
  final value = _history;
  if (value == null) return null;
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? id;
@override final  DateTime? inspectedAt;
@override final  String? inspectedByMembershipId;
@override final  String? inspectionNote;
 final  List<ReturnLineView>? _lines;
@override List<ReturnLineView>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
@override final  String? number;
@override final  DateTime? receivedAt;
@override final  String? receivedByMembershipId;
@override final  ReturnViewStatus? status;
@override final  DateTime? updatedAt;
@override final  int? version;

/// Create a copy of ReturnView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnViewCopyWith<_ReturnView> get copyWith => __$ReturnViewCopyWithImpl<_ReturnView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnView&&(identical(other.creditNoteDecision, creditNoteDecision) || other.creditNoteDecision == creditNoteDecision)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.dispatch, dispatch) || other.dispatch == dispatch)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.godownName, godownName) || other.godownName == godownName)&&const DeepCollectionEquality().equals(other._history, _history)&&(identical(other.id, id) || other.id == id)&&(identical(other.inspectedAt, inspectedAt) || other.inspectedAt == inspectedAt)&&(identical(other.inspectedByMembershipId, inspectedByMembershipId) || other.inspectedByMembershipId == inspectedByMembershipId)&&(identical(other.inspectionNote, inspectionNote) || other.inspectionNote == inspectionNote)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.receivedByMembershipId, receivedByMembershipId) || other.receivedByMembershipId == receivedByMembershipId)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,creditNoteDecision,customer,dispatch,godownId,godownName,const DeepCollectionEquality().hash(_history),id,inspectedAt,inspectedByMembershipId,inspectionNote,const DeepCollectionEquality().hash(_lines),note,number,receivedAt,receivedByMembershipId,status,updatedAt,version);

@override
String toString() {
  return 'ReturnView(creditNoteDecision: $creditNoteDecision, customer: $customer, dispatch: $dispatch, godownId: $godownId, godownName: $godownName, history: $history, id: $id, inspectedAt: $inspectedAt, inspectedByMembershipId: $inspectedByMembershipId, inspectionNote: $inspectionNote, lines: $lines, note: $note, number: $number, receivedAt: $receivedAt, receivedByMembershipId: $receivedByMembershipId, status: $status, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ReturnViewCopyWith<$Res> implements $ReturnViewCopyWith<$Res> {
  factory _$ReturnViewCopyWith(_ReturnView value, $Res Function(_ReturnView) _then) = __$ReturnViewCopyWithImpl;
@override @useResult
$Res call({
 ReturnViewCreditNoteDecision? creditNoteDecision, ReturnCustomerRef? customer, ReturnDispatchRef? dispatch, String? godownId, String? godownName, List<AuditSummary>? history, String? id, DateTime? inspectedAt, String? inspectedByMembershipId, String? inspectionNote, List<ReturnLineView>? lines, String? note, String? number, DateTime? receivedAt, String? receivedByMembershipId, ReturnViewStatus? status, DateTime? updatedAt, int? version
});


@override $ReturnCustomerRefCopyWith<$Res>? get customer;@override $ReturnDispatchRefCopyWith<$Res>? get dispatch;

}
/// @nodoc
class __$ReturnViewCopyWithImpl<$Res>
    implements _$ReturnViewCopyWith<$Res> {
  __$ReturnViewCopyWithImpl(this._self, this._then);

  final _ReturnView _self;
  final $Res Function(_ReturnView) _then;

/// Create a copy of ReturnView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? creditNoteDecision = freezed,Object? customer = freezed,Object? dispatch = freezed,Object? godownId = freezed,Object? godownName = freezed,Object? history = freezed,Object? id = freezed,Object? inspectedAt = freezed,Object? inspectedByMembershipId = freezed,Object? inspectionNote = freezed,Object? lines = freezed,Object? note = freezed,Object? number = freezed,Object? receivedAt = freezed,Object? receivedByMembershipId = freezed,Object? status = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_ReturnView(
creditNoteDecision: freezed == creditNoteDecision ? _self.creditNoteDecision : creditNoteDecision // ignore: cast_nullable_to_non_nullable
as ReturnViewCreditNoteDecision?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as ReturnCustomerRef?,dispatch: freezed == dispatch ? _self.dispatch : dispatch // ignore: cast_nullable_to_non_nullable
as ReturnDispatchRef?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,godownName: freezed == godownName ? _self.godownName : godownName // ignore: cast_nullable_to_non_nullable
as String?,history: freezed == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<AuditSummary>?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,inspectedAt: freezed == inspectedAt ? _self.inspectedAt : inspectedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,inspectedByMembershipId: freezed == inspectedByMembershipId ? _self.inspectedByMembershipId : inspectedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,inspectionNote: freezed == inspectionNote ? _self.inspectionNote : inspectionNote // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<ReturnLineView>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,receivedByMembershipId: freezed == receivedByMembershipId ? _self.receivedByMembershipId : receivedByMembershipId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReturnViewStatus?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ReturnView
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
}/// Create a copy of ReturnView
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
