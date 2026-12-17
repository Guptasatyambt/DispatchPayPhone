// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_dispatch_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateDispatchRequest {

 String? get customerId; String? get dispatchDate; String? get driverName; String? get driverPhone; String? get godownId; String? get id; List<DispatchLineRequest>? get lines; String? get note;/// fulfils that confirmed order: customer and godown are the order's, and omitted.
///                 lines mean every remaining quantity.
 String? get orderId; String? get transportReference; String? get vehicleNumber;
/// Create a copy of CreateDispatchRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateDispatchRequestCopyWith<CreateDispatchRequest> get copyWith => _$CreateDispatchRequestCopyWithImpl<CreateDispatchRequest>(this as CreateDispatchRequest, _$identity);

  /// Serializes this CreateDispatchRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateDispatchRequest&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.dispatchDate, dispatchDate) || other.dispatchDate == dispatchDate)&&(identical(other.driverName, driverName) || other.driverName == driverName)&&(identical(other.driverPhone, driverPhone) || other.driverPhone == driverPhone)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.transportReference, transportReference) || other.transportReference == transportReference)&&(identical(other.vehicleNumber, vehicleNumber) || other.vehicleNumber == vehicleNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerId,dispatchDate,driverName,driverPhone,godownId,id,const DeepCollectionEquality().hash(lines),note,orderId,transportReference,vehicleNumber);

@override
String toString() {
  return 'CreateDispatchRequest(customerId: $customerId, dispatchDate: $dispatchDate, driverName: $driverName, driverPhone: $driverPhone, godownId: $godownId, id: $id, lines: $lines, note: $note, orderId: $orderId, transportReference: $transportReference, vehicleNumber: $vehicleNumber)';
}


}

/// @nodoc
abstract mixin class $CreateDispatchRequestCopyWith<$Res>  {
  factory $CreateDispatchRequestCopyWith(CreateDispatchRequest value, $Res Function(CreateDispatchRequest) _then) = _$CreateDispatchRequestCopyWithImpl;
@useResult
$Res call({
 String? customerId, String? dispatchDate, String? driverName, String? driverPhone, String? godownId, String? id, List<DispatchLineRequest>? lines, String? note, String? orderId, String? transportReference, String? vehicleNumber
});




}
/// @nodoc
class _$CreateDispatchRequestCopyWithImpl<$Res>
    implements $CreateDispatchRequestCopyWith<$Res> {
  _$CreateDispatchRequestCopyWithImpl(this._self, this._then);

  final CreateDispatchRequest _self;
  final $Res Function(CreateDispatchRequest) _then;

/// Create a copy of CreateDispatchRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerId = freezed,Object? dispatchDate = freezed,Object? driverName = freezed,Object? driverPhone = freezed,Object? godownId = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? orderId = freezed,Object? transportReference = freezed,Object? vehicleNumber = freezed,}) {
  return _then(_self.copyWith(
customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,dispatchDate: freezed == dispatchDate ? _self.dispatchDate : dispatchDate // ignore: cast_nullable_to_non_nullable
as String?,driverName: freezed == driverName ? _self.driverName : driverName // ignore: cast_nullable_to_non_nullable
as String?,driverPhone: freezed == driverPhone ? _self.driverPhone : driverPhone // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<DispatchLineRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,transportReference: freezed == transportReference ? _self.transportReference : transportReference // ignore: cast_nullable_to_non_nullable
as String?,vehicleNumber: freezed == vehicleNumber ? _self.vehicleNumber : vehicleNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateDispatchRequest].
extension CreateDispatchRequestPatterns on CreateDispatchRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateDispatchRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateDispatchRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateDispatchRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateDispatchRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateDispatchRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateDispatchRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? customerId,  String? dispatchDate,  String? driverName,  String? driverPhone,  String? godownId,  String? id,  List<DispatchLineRequest>? lines,  String? note,  String? orderId,  String? transportReference,  String? vehicleNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateDispatchRequest() when $default != null:
return $default(_that.customerId,_that.dispatchDate,_that.driverName,_that.driverPhone,_that.godownId,_that.id,_that.lines,_that.note,_that.orderId,_that.transportReference,_that.vehicleNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? customerId,  String? dispatchDate,  String? driverName,  String? driverPhone,  String? godownId,  String? id,  List<DispatchLineRequest>? lines,  String? note,  String? orderId,  String? transportReference,  String? vehicleNumber)  $default,) {final _that = this;
switch (_that) {
case _CreateDispatchRequest():
return $default(_that.customerId,_that.dispatchDate,_that.driverName,_that.driverPhone,_that.godownId,_that.id,_that.lines,_that.note,_that.orderId,_that.transportReference,_that.vehicleNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? customerId,  String? dispatchDate,  String? driverName,  String? driverPhone,  String? godownId,  String? id,  List<DispatchLineRequest>? lines,  String? note,  String? orderId,  String? transportReference,  String? vehicleNumber)?  $default,) {final _that = this;
switch (_that) {
case _CreateDispatchRequest() when $default != null:
return $default(_that.customerId,_that.dispatchDate,_that.driverName,_that.driverPhone,_that.godownId,_that.id,_that.lines,_that.note,_that.orderId,_that.transportReference,_that.vehicleNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateDispatchRequest implements CreateDispatchRequest {
  const _CreateDispatchRequest({this.customerId, this.dispatchDate, this.driverName, this.driverPhone, this.godownId, this.id, final  List<DispatchLineRequest>? lines, this.note, this.orderId, this.transportReference, this.vehicleNumber}): _lines = lines;
  factory _CreateDispatchRequest.fromJson(Map<String, dynamic> json) => _$CreateDispatchRequestFromJson(json);

@override final  String? customerId;
@override final  String? dispatchDate;
@override final  String? driverName;
@override final  String? driverPhone;
@override final  String? godownId;
@override final  String? id;
 final  List<DispatchLineRequest>? _lines;
@override List<DispatchLineRequest>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? note;
/// fulfils that confirmed order: customer and godown are the order's, and omitted.
///                 lines mean every remaining quantity.
@override final  String? orderId;
@override final  String? transportReference;
@override final  String? vehicleNumber;

/// Create a copy of CreateDispatchRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateDispatchRequestCopyWith<_CreateDispatchRequest> get copyWith => __$CreateDispatchRequestCopyWithImpl<_CreateDispatchRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateDispatchRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateDispatchRequest&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.dispatchDate, dispatchDate) || other.dispatchDate == dispatchDate)&&(identical(other.driverName, driverName) || other.driverName == driverName)&&(identical(other.driverPhone, driverPhone) || other.driverPhone == driverPhone)&&(identical(other.godownId, godownId) || other.godownId == godownId)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.note, note) || other.note == note)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.transportReference, transportReference) || other.transportReference == transportReference)&&(identical(other.vehicleNumber, vehicleNumber) || other.vehicleNumber == vehicleNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerId,dispatchDate,driverName,driverPhone,godownId,id,const DeepCollectionEquality().hash(_lines),note,orderId,transportReference,vehicleNumber);

@override
String toString() {
  return 'CreateDispatchRequest(customerId: $customerId, dispatchDate: $dispatchDate, driverName: $driverName, driverPhone: $driverPhone, godownId: $godownId, id: $id, lines: $lines, note: $note, orderId: $orderId, transportReference: $transportReference, vehicleNumber: $vehicleNumber)';
}


}

/// @nodoc
abstract mixin class _$CreateDispatchRequestCopyWith<$Res> implements $CreateDispatchRequestCopyWith<$Res> {
  factory _$CreateDispatchRequestCopyWith(_CreateDispatchRequest value, $Res Function(_CreateDispatchRequest) _then) = __$CreateDispatchRequestCopyWithImpl;
@override @useResult
$Res call({
 String? customerId, String? dispatchDate, String? driverName, String? driverPhone, String? godownId, String? id, List<DispatchLineRequest>? lines, String? note, String? orderId, String? transportReference, String? vehicleNumber
});




}
/// @nodoc
class __$CreateDispatchRequestCopyWithImpl<$Res>
    implements _$CreateDispatchRequestCopyWith<$Res> {
  __$CreateDispatchRequestCopyWithImpl(this._self, this._then);

  final _CreateDispatchRequest _self;
  final $Res Function(_CreateDispatchRequest) _then;

/// Create a copy of CreateDispatchRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerId = freezed,Object? dispatchDate = freezed,Object? driverName = freezed,Object? driverPhone = freezed,Object? godownId = freezed,Object? id = freezed,Object? lines = freezed,Object? note = freezed,Object? orderId = freezed,Object? transportReference = freezed,Object? vehicleNumber = freezed,}) {
  return _then(_CreateDispatchRequest(
customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,dispatchDate: freezed == dispatchDate ? _self.dispatchDate : dispatchDate // ignore: cast_nullable_to_non_nullable
as String?,driverName: freezed == driverName ? _self.driverName : driverName // ignore: cast_nullable_to_non_nullable
as String?,driverPhone: freezed == driverPhone ? _self.driverPhone : driverPhone // ignore: cast_nullable_to_non_nullable
as String?,godownId: freezed == godownId ? _self.godownId : godownId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<DispatchLineRequest>?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,transportReference: freezed == transportReference ? _self.transportReference : transportReference // ignore: cast_nullable_to_non_nullable
as String?,vehicleNumber: freezed == vehicleNumber ? _self.vehicleNumber : vehicleNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
