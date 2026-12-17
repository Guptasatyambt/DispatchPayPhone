// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_order_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateOrderRequest {

 String get customerId; String get godownId; List<OrderLineRequest> get lines; List<OrderChargeRequest>? get charges; String? get id; String? get note; String? get promisedDate; String? get requestedDate;
/// Create a copy of CreateOrderRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateOrderRequestCopyWith<CreateOrderRequest> get copyWith => _$CreateOrderRequestCopyWithImpl<CreateOrderRequest>(this as CreateOrderRequest, _$identity);

  /// Serializes this CreateOrderRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateOrderRequest&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&const DeepCollectionEquality().equals(other.lines, lines)&&const DeepCollectionEquality().equals(other.charges, charges)&&(identical(other.id, id) || other.id == id)&&(identical(other.note, note) || other.note == note)&&(identical(other.promisedDate, promisedDate) || other.promisedDate == promisedDate)&&(identical(other.requestedDate, requestedDate) || other.requestedDate == requestedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerId,godownId,const DeepCollectionEquality().hash(lines),const DeepCollectionEquality().hash(charges),id,note,promisedDate,requestedDate);

@override
String toString() {
  return 'CreateOrderRequest(customerId: $customerId, godownId: $godownId, lines: $lines, charges: $charges, id: $id, note: $note, promisedDate: $promisedDate, requestedDate: $requestedDate)';
}


}

/// @nodoc
abstract mixin class $CreateOrderRequestCopyWith<$Res>  {
  factory $CreateOrderRequestCopyWith(CreateOrderRequest value, $Res Function(CreateOrderRequest) _then) = _$CreateOrderRequestCopyWithImpl;
@useResult
$Res call({
 String customerId, String godownId, List<OrderLineRequest> lines, List<OrderChargeRequest>? charges, String? id, String? note, String? promisedDate, String? requestedDate
});




}
/// @nodoc
class _$CreateOrderRequestCopyWithImpl<$Res>
    implements $CreateOrderRequestCopyWith<$Res> {
  _$CreateOrderRequestCopyWithImpl(this._self, this._then);

  final CreateOrderRequest _self;
  final $Res Function(CreateOrderRequest) _then;

/// Create a copy of CreateOrderRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerId = null,Object? godownId = null,Object? lines = null,Object? charges = freezed,Object? id = freezed,Object? note = freezed,Object? promisedDate = freezed,Object? requestedDate = freezed,}) {
  return _then(_self.copyWith(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,godownId: null == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<OrderLineRequest>,charges: freezed == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as List<OrderChargeRequest>?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,promisedDate: freezed == promisedDate ? _self.promisedDate : promisedDate // ignore: cast_nullable_to_non_nullable
as String?,requestedDate: freezed == requestedDate ? _self.requestedDate : requestedDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateOrderRequest].
extension CreateOrderRequestPatterns on CreateOrderRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateOrderRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateOrderRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateOrderRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateOrderRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateOrderRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateOrderRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String customerId,  String godownId,  List<OrderLineRequest> lines,  List<OrderChargeRequest>? charges,  String? id,  String? note,  String? promisedDate,  String? requestedDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateOrderRequest() when $default != null:
return $default(_that.customerId,_that.godownId,_that.lines,_that.charges,_that.id,_that.note,_that.promisedDate,_that.requestedDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String customerId,  String godownId,  List<OrderLineRequest> lines,  List<OrderChargeRequest>? charges,  String? id,  String? note,  String? promisedDate,  String? requestedDate)  $default,) {final _that = this;
switch (_that) {
case _CreateOrderRequest():
return $default(_that.customerId,_that.godownId,_that.lines,_that.charges,_that.id,_that.note,_that.promisedDate,_that.requestedDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String customerId,  String godownId,  List<OrderLineRequest> lines,  List<OrderChargeRequest>? charges,  String? id,  String? note,  String? promisedDate,  String? requestedDate)?  $default,) {final _that = this;
switch (_that) {
case _CreateOrderRequest() when $default != null:
return $default(_that.customerId,_that.godownId,_that.lines,_that.charges,_that.id,_that.note,_that.promisedDate,_that.requestedDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateOrderRequest implements CreateOrderRequest {
  const _CreateOrderRequest({required this.customerId, required this.godownId, required final  List<OrderLineRequest> lines, final  List<OrderChargeRequest>? charges, this.id, this.note, this.promisedDate, this.requestedDate}): _lines = lines,_charges = charges;
  factory _CreateOrderRequest.fromJson(Map<String, dynamic> json) => _$CreateOrderRequestFromJson(json);

@override final  String customerId;
@override final  String godownId;
 final  List<OrderLineRequest> _lines;
@override List<OrderLineRequest> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

 final  List<OrderChargeRequest>? _charges;
@override List<OrderChargeRequest>? get charges {
  final value = _charges;
  if (value == null) return null;
  if (_charges is EqualUnmodifiableListView) return _charges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? id;
@override final  String? note;
@override final  String? promisedDate;
@override final  String? requestedDate;

/// Create a copy of CreateOrderRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateOrderRequestCopyWith<_CreateOrderRequest> get copyWith => __$CreateOrderRequestCopyWithImpl<_CreateOrderRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateOrderRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateOrderRequest&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&const DeepCollectionEquality().equals(other._lines, _lines)&&const DeepCollectionEquality().equals(other._charges, _charges)&&(identical(other.id, id) || other.id == id)&&(identical(other.note, note) || other.note == note)&&(identical(other.promisedDate, promisedDate) || other.promisedDate == promisedDate)&&(identical(other.requestedDate, requestedDate) || other.requestedDate == requestedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerId,godownId,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_charges),id,note,promisedDate,requestedDate);

@override
String toString() {
  return 'CreateOrderRequest(customerId: $customerId, godownId: $godownId, lines: $lines, charges: $charges, id: $id, note: $note, promisedDate: $promisedDate, requestedDate: $requestedDate)';
}


}

/// @nodoc
abstract mixin class _$CreateOrderRequestCopyWith<$Res> implements $CreateOrderRequestCopyWith<$Res> {
  factory _$CreateOrderRequestCopyWith(_CreateOrderRequest value, $Res Function(_CreateOrderRequest) _then) = __$CreateOrderRequestCopyWithImpl;
@override @useResult
$Res call({
 String customerId, String godownId, List<OrderLineRequest> lines, List<OrderChargeRequest>? charges, String? id, String? note, String? promisedDate, String? requestedDate
});




}
/// @nodoc
class __$CreateOrderRequestCopyWithImpl<$Res>
    implements _$CreateOrderRequestCopyWith<$Res> {
  __$CreateOrderRequestCopyWithImpl(this._self, this._then);

  final _CreateOrderRequest _self;
  final $Res Function(_CreateOrderRequest) _then;

/// Create a copy of CreateOrderRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerId = null,Object? godownId = null,Object? lines = null,Object? charges = freezed,Object? id = freezed,Object? note = freezed,Object? promisedDate = freezed,Object? requestedDate = freezed,}) {
  return _then(_CreateOrderRequest(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,godownId: null == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<OrderLineRequest>,charges: freezed == charges ? _self._charges : charges // ignore: cast_nullable_to_non_nullable
as List<OrderChargeRequest>?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,promisedDate: freezed == promisedDate ? _self.promisedDate : promisedDate // ignore: cast_nullable_to_non_nullable
as String?,requestedDate: freezed == requestedDate ? _self.requestedDate : requestedDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
