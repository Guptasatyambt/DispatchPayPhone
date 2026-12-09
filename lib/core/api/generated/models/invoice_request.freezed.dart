// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvoiceRequest {

 List<InvoiceChargeRequest>? get charges; int? get discountAmount; String? get dueDate; int? get goodsAmount; String? get invoiceDate; String? get note; String? get number;
/// Create a copy of InvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceRequestCopyWith<InvoiceRequest> get copyWith => _$InvoiceRequestCopyWithImpl<InvoiceRequest>(this as InvoiceRequest, _$identity);

  /// Serializes this InvoiceRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceRequest&&const DeepCollectionEquality().equals(other.charges, charges)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.goodsAmount, goodsAmount) || other.goodsAmount == goodsAmount)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(charges),discountAmount,dueDate,goodsAmount,invoiceDate,note,number);

@override
String toString() {
  return 'InvoiceRequest(charges: $charges, discountAmount: $discountAmount, dueDate: $dueDate, goodsAmount: $goodsAmount, invoiceDate: $invoiceDate, note: $note, number: $number)';
}


}

/// @nodoc
abstract mixin class $InvoiceRequestCopyWith<$Res>  {
  factory $InvoiceRequestCopyWith(InvoiceRequest value, $Res Function(InvoiceRequest) _then) = _$InvoiceRequestCopyWithImpl;
@useResult
$Res call({
 List<InvoiceChargeRequest>? charges, int? discountAmount, String? dueDate, int? goodsAmount, String? invoiceDate, String? note, String? number
});




}
/// @nodoc
class _$InvoiceRequestCopyWithImpl<$Res>
    implements $InvoiceRequestCopyWith<$Res> {
  _$InvoiceRequestCopyWithImpl(this._self, this._then);

  final InvoiceRequest _self;
  final $Res Function(InvoiceRequest) _then;

/// Create a copy of InvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? charges = freezed,Object? discountAmount = freezed,Object? dueDate = freezed,Object? goodsAmount = freezed,Object? invoiceDate = freezed,Object? note = freezed,Object? number = freezed,}) {
  return _then(_self.copyWith(
charges: freezed == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as List<InvoiceChargeRequest>?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,goodsAmount: freezed == goodsAmount ? _self.goodsAmount : goodsAmount // ignore: cast_nullable_to_non_nullable
as int?,invoiceDate: freezed == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvoiceRequest].
extension InvoiceRequestPatterns on InvoiceRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceRequest value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceRequest value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<InvoiceChargeRequest>? charges,  int? discountAmount,  String? dueDate,  int? goodsAmount,  String? invoiceDate,  String? note,  String? number)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvoiceRequest() when $default != null:
return $default(_that.charges,_that.discountAmount,_that.dueDate,_that.goodsAmount,_that.invoiceDate,_that.note,_that.number);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<InvoiceChargeRequest>? charges,  int? discountAmount,  String? dueDate,  int? goodsAmount,  String? invoiceDate,  String? note,  String? number)  $default,) {final _that = this;
switch (_that) {
case _InvoiceRequest():
return $default(_that.charges,_that.discountAmount,_that.dueDate,_that.goodsAmount,_that.invoiceDate,_that.note,_that.number);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<InvoiceChargeRequest>? charges,  int? discountAmount,  String? dueDate,  int? goodsAmount,  String? invoiceDate,  String? note,  String? number)?  $default,) {final _that = this;
switch (_that) {
case _InvoiceRequest() when $default != null:
return $default(_that.charges,_that.discountAmount,_that.dueDate,_that.goodsAmount,_that.invoiceDate,_that.note,_that.number);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvoiceRequest implements InvoiceRequest {
  const _InvoiceRequest({final  List<InvoiceChargeRequest>? charges, this.discountAmount, this.dueDate, this.goodsAmount, this.invoiceDate, this.note, this.number}): _charges = charges;
  factory _InvoiceRequest.fromJson(Map<String, dynamic> json) => _$InvoiceRequestFromJson(json);

 final  List<InvoiceChargeRequest>? _charges;
@override List<InvoiceChargeRequest>? get charges {
  final value = _charges;
  if (value == null) return null;
  if (_charges is EqualUnmodifiableListView) return _charges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? discountAmount;
@override final  String? dueDate;
@override final  int? goodsAmount;
@override final  String? invoiceDate;
@override final  String? note;
@override final  String? number;

/// Create a copy of InvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceRequestCopyWith<_InvoiceRequest> get copyWith => __$InvoiceRequestCopyWithImpl<_InvoiceRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceRequest&&const DeepCollectionEquality().equals(other._charges, _charges)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.goodsAmount, goodsAmount) || other.goodsAmount == goodsAmount)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&(identical(other.note, note) || other.note == note)&&(identical(other.number, number) || other.number == number));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_charges),discountAmount,dueDate,goodsAmount,invoiceDate,note,number);

@override
String toString() {
  return 'InvoiceRequest(charges: $charges, discountAmount: $discountAmount, dueDate: $dueDate, goodsAmount: $goodsAmount, invoiceDate: $invoiceDate, note: $note, number: $number)';
}


}

/// @nodoc
abstract mixin class _$InvoiceRequestCopyWith<$Res> implements $InvoiceRequestCopyWith<$Res> {
  factory _$InvoiceRequestCopyWith(_InvoiceRequest value, $Res Function(_InvoiceRequest) _then) = __$InvoiceRequestCopyWithImpl;
@override @useResult
$Res call({
 List<InvoiceChargeRequest>? charges, int? discountAmount, String? dueDate, int? goodsAmount, String? invoiceDate, String? note, String? number
});




}
/// @nodoc
class __$InvoiceRequestCopyWithImpl<$Res>
    implements _$InvoiceRequestCopyWith<$Res> {
  __$InvoiceRequestCopyWithImpl(this._self, this._then);

  final _InvoiceRequest _self;
  final $Res Function(_InvoiceRequest) _then;

/// Create a copy of InvoiceRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? charges = freezed,Object? discountAmount = freezed,Object? dueDate = freezed,Object? goodsAmount = freezed,Object? invoiceDate = freezed,Object? note = freezed,Object? number = freezed,}) {
  return _then(_InvoiceRequest(
charges: freezed == charges ? _self._charges : charges // ignore: cast_nullable_to_non_nullable
as List<InvoiceChargeRequest>?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,goodsAmount: freezed == goodsAmount ? _self.goodsAmount : goodsAmount // ignore: cast_nullable_to_non_nullable
as int?,invoiceDate: freezed == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
