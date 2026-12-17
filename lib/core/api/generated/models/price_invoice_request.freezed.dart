// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_invoice_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PriceInvoiceRequest {

 int get version; List<InvoiceChargeRequest>? get charges; String? get dueDate; List<InvoiceLinePriceRequest>? get lines; String? get note;
/// Create a copy of PriceInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceInvoiceRequestCopyWith<PriceInvoiceRequest> get copyWith => _$PriceInvoiceRequestCopyWithImpl<PriceInvoiceRequest>(this as PriceInvoiceRequest, _$identity);

  /// Serializes this PriceInvoiceRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceInvoiceRequest&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.charges, charges)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,const DeepCollectionEquality().hash(charges),dueDate,const DeepCollectionEquality().hash(lines),note);

@override
String toString() {
  return 'PriceInvoiceRequest(version: $version, charges: $charges, dueDate: $dueDate, lines: $lines, note: $note)';
}


}

/// @nodoc
abstract mixin class $PriceInvoiceRequestCopyWith<$Res>  {
  factory $PriceInvoiceRequestCopyWith(PriceInvoiceRequest value, $Res Function(PriceInvoiceRequest) _then) = _$PriceInvoiceRequestCopyWithImpl;
@useResult
$Res call({
 int version, List<InvoiceChargeRequest>? charges, String? dueDate, List<InvoiceLinePriceRequest>? lines, String? note
});




}
/// @nodoc
class _$PriceInvoiceRequestCopyWithImpl<$Res>
    implements $PriceInvoiceRequestCopyWith<$Res> {
  _$PriceInvoiceRequestCopyWithImpl(this._self, this._then);

  final PriceInvoiceRequest _self;
  final $Res Function(PriceInvoiceRequest) _then;

/// Create a copy of PriceInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? charges = freezed,Object? dueDate = freezed,Object? lines = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,charges: freezed == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as List<InvoiceChargeRequest>?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InvoiceLinePriceRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PriceInvoiceRequest].
extension PriceInvoiceRequestPatterns on PriceInvoiceRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceInvoiceRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceInvoiceRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceInvoiceRequest value)  $default,){
final _that = this;
switch (_that) {
case _PriceInvoiceRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceInvoiceRequest value)?  $default,){
final _that = this;
switch (_that) {
case _PriceInvoiceRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  List<InvoiceChargeRequest>? charges,  String? dueDate,  List<InvoiceLinePriceRequest>? lines,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceInvoiceRequest() when $default != null:
return $default(_that.version,_that.charges,_that.dueDate,_that.lines,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  List<InvoiceChargeRequest>? charges,  String? dueDate,  List<InvoiceLinePriceRequest>? lines,  String? note)  $default,) {final _that = this;
switch (_that) {
case _PriceInvoiceRequest():
return $default(_that.version,_that.charges,_that.dueDate,_that.lines,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  List<InvoiceChargeRequest>? charges,  String? dueDate,  List<InvoiceLinePriceRequest>? lines,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _PriceInvoiceRequest() when $default != null:
return $default(_that.version,_that.charges,_that.dueDate,_that.lines,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PriceInvoiceRequest implements PriceInvoiceRequest {
  const _PriceInvoiceRequest({required this.version, final  List<InvoiceChargeRequest>? charges, this.dueDate, final  List<InvoiceLinePriceRequest>? lines, this.note}): _charges = charges,_lines = lines;
  factory _PriceInvoiceRequest.fromJson(Map<String, dynamic> json) => _$PriceInvoiceRequestFromJson(json);

@override final  int version;
 final  List<InvoiceChargeRequest>? _charges;
@override List<InvoiceChargeRequest>? get charges {
  final value = _charges;
  if (value == null) return null;
  if (_charges is EqualUnmodifiableListView) return _charges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? dueDate;
 final  List<InvoiceLinePriceRequest>? _lines;
@override List<InvoiceLinePriceRequest>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;

/// Create a copy of PriceInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceInvoiceRequestCopyWith<_PriceInvoiceRequest> get copyWith => __$PriceInvoiceRequestCopyWithImpl<_PriceInvoiceRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PriceInvoiceRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceInvoiceRequest&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other._charges, _charges)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,const DeepCollectionEquality().hash(_charges),dueDate,const DeepCollectionEquality().hash(_lines),note);

@override
String toString() {
  return 'PriceInvoiceRequest(version: $version, charges: $charges, dueDate: $dueDate, lines: $lines, note: $note)';
}


}

/// @nodoc
abstract mixin class _$PriceInvoiceRequestCopyWith<$Res> implements $PriceInvoiceRequestCopyWith<$Res> {
  factory _$PriceInvoiceRequestCopyWith(_PriceInvoiceRequest value, $Res Function(_PriceInvoiceRequest) _then) = __$PriceInvoiceRequestCopyWithImpl;
@override @useResult
$Res call({
 int version, List<InvoiceChargeRequest>? charges, String? dueDate, List<InvoiceLinePriceRequest>? lines, String? note
});




}
/// @nodoc
class __$PriceInvoiceRequestCopyWithImpl<$Res>
    implements _$PriceInvoiceRequestCopyWith<$Res> {
  __$PriceInvoiceRequestCopyWithImpl(this._self, this._then);

  final _PriceInvoiceRequest _self;
  final $Res Function(_PriceInvoiceRequest) _then;

/// Create a copy of PriceInvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? charges = freezed,Object? dueDate = freezed,Object? lines = freezed,Object? note = freezed,}) {
  return _then(_PriceInvoiceRequest(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,charges: freezed == charges ? _self._charges : charges // ignore: cast_nullable_to_non_nullable
as List<InvoiceChargeRequest>?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<InvoiceLinePriceRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
