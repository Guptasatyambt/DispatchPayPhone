// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_invoice_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateInvoiceRequest {

 String get customerId; List<InvoiceChargeRequest>? get charges; String? get dueDate; String? get invoiceDate; List<IssueLineRequest>? get lines; String? get note;
/// Create a copy of CreateInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateInvoiceRequestCopyWith<CreateInvoiceRequest> get copyWith => _$CreateInvoiceRequestCopyWithImpl<CreateInvoiceRequest>(this as CreateInvoiceRequest, _$identity);

  /// Serializes this CreateInvoiceRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateInvoiceRequest&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other.charges, charges)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerId,const DeepCollectionEquality().hash(charges),dueDate,invoiceDate,const DeepCollectionEquality().hash(lines),note);

@override
String toString() {
  return 'CreateInvoiceRequest(customerId: $customerId, charges: $charges, dueDate: $dueDate, invoiceDate: $invoiceDate, lines: $lines, note: $note)';
}


}

/// @nodoc
abstract mixin class $CreateInvoiceRequestCopyWith<$Res>  {
  factory $CreateInvoiceRequestCopyWith(CreateInvoiceRequest value, $Res Function(CreateInvoiceRequest) _then) = _$CreateInvoiceRequestCopyWithImpl;
@useResult
$Res call({
 String customerId, List<InvoiceChargeRequest>? charges, String? dueDate, String? invoiceDate, List<IssueLineRequest>? lines, String? note
});




}
/// @nodoc
class _$CreateInvoiceRequestCopyWithImpl<$Res>
    implements $CreateInvoiceRequestCopyWith<$Res> {
  _$CreateInvoiceRequestCopyWithImpl(this._self, this._then);

  final CreateInvoiceRequest _self;
  final $Res Function(CreateInvoiceRequest) _then;

/// Create a copy of CreateInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerId = null,Object? charges = freezed,Object? dueDate = freezed,Object? invoiceDate = freezed,Object? lines = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,charges: freezed == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as List<InvoiceChargeRequest>?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,invoiceDate: freezed == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<IssueLineRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateInvoiceRequest].
extension CreateInvoiceRequestPatterns on CreateInvoiceRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateInvoiceRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateInvoiceRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateInvoiceRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateInvoiceRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateInvoiceRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateInvoiceRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String customerId,  List<InvoiceChargeRequest>? charges,  String? dueDate,  String? invoiceDate,  List<IssueLineRequest>? lines,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateInvoiceRequest() when $default != null:
return $default(_that.customerId,_that.charges,_that.dueDate,_that.invoiceDate,_that.lines,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String customerId,  List<InvoiceChargeRequest>? charges,  String? dueDate,  String? invoiceDate,  List<IssueLineRequest>? lines,  String? note)  $default,) {final _that = this;
switch (_that) {
case _CreateInvoiceRequest():
return $default(_that.customerId,_that.charges,_that.dueDate,_that.invoiceDate,_that.lines,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String customerId,  List<InvoiceChargeRequest>? charges,  String? dueDate,  String? invoiceDate,  List<IssueLineRequest>? lines,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _CreateInvoiceRequest() when $default != null:
return $default(_that.customerId,_that.charges,_that.dueDate,_that.invoiceDate,_that.lines,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateInvoiceRequest implements CreateInvoiceRequest {
  const _CreateInvoiceRequest({required this.customerId, final  List<InvoiceChargeRequest>? charges, this.dueDate, this.invoiceDate, final  List<IssueLineRequest>? lines, this.note}): _charges = charges,_lines = lines;
  factory _CreateInvoiceRequest.fromJson(Map<String, dynamic> json) => _$CreateInvoiceRequestFromJson(json);

@override final  String customerId;
 final  List<InvoiceChargeRequest>? _charges;
@override List<InvoiceChargeRequest>? get charges {
  final value = _charges;
  if (value == null) return null;
  if (_charges is EqualUnmodifiableListView) return _charges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? dueDate;
@override final  String? invoiceDate;
 final  List<IssueLineRequest>? _lines;
@override List<IssueLineRequest>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;

/// Create a copy of CreateInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateInvoiceRequestCopyWith<_CreateInvoiceRequest> get copyWith => __$CreateInvoiceRequestCopyWithImpl<_CreateInvoiceRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateInvoiceRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateInvoiceRequest&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other._charges, _charges)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerId,const DeepCollectionEquality().hash(_charges),dueDate,invoiceDate,const DeepCollectionEquality().hash(_lines),note);

@override
String toString() {
  return 'CreateInvoiceRequest(customerId: $customerId, charges: $charges, dueDate: $dueDate, invoiceDate: $invoiceDate, lines: $lines, note: $note)';
}


}

/// @nodoc
abstract mixin class _$CreateInvoiceRequestCopyWith<$Res> implements $CreateInvoiceRequestCopyWith<$Res> {
  factory _$CreateInvoiceRequestCopyWith(_CreateInvoiceRequest value, $Res Function(_CreateInvoiceRequest) _then) = __$CreateInvoiceRequestCopyWithImpl;
@override @useResult
$Res call({
 String customerId, List<InvoiceChargeRequest>? charges, String? dueDate, String? invoiceDate, List<IssueLineRequest>? lines, String? note
});




}
/// @nodoc
class __$CreateInvoiceRequestCopyWithImpl<$Res>
    implements _$CreateInvoiceRequestCopyWith<$Res> {
  __$CreateInvoiceRequestCopyWithImpl(this._self, this._then);

  final _CreateInvoiceRequest _self;
  final $Res Function(_CreateInvoiceRequest) _then;

/// Create a copy of CreateInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerId = null,Object? charges = freezed,Object? dueDate = freezed,Object? invoiceDate = freezed,Object? lines = freezed,Object? note = freezed,}) {
  return _then(_CreateInvoiceRequest(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,charges: freezed == charges ? _self._charges : charges // ignore: cast_nullable_to_non_nullable
as List<InvoiceChargeRequest>?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,invoiceDate: freezed == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<IssueLineRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
