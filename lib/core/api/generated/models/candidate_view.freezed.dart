// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CandidateView {

 String? get dueDate; String? get invoiceDate; String? get invoiceId; String? get invoiceKind;/// <code>null</code> for an opening balance
 String? get invoiceNumber; int? get outstandingAmount; List<String>? get reasons;/// <code>null</code> unless the latest decision on it rejected it
 RejectionView? get rejection; List<CandidateViewRules>? get rules; CandidateViewStrength? get strength;/// what the rules suggest allocating; never more than the outstanding or the.
///                         record's unapplied amount.
 int? get suggestedAmount; int? get totalAmount;
/// Create a copy of CandidateView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateViewCopyWith<CandidateView> get copyWith => _$CandidateViewCopyWithImpl<CandidateView>(this as CandidateView, _$identity);

  /// Serializes this CandidateView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateView&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceKind, invoiceKind) || other.invoiceKind == invoiceKind)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.outstandingAmount, outstandingAmount) || other.outstandingAmount == outstandingAmount)&&const DeepCollectionEquality().equals(other.reasons, reasons)&&(identical(other.rejection, rejection) || other.rejection == rejection)&&const DeepCollectionEquality().equals(other.rules, rules)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.suggestedAmount, suggestedAmount) || other.suggestedAmount == suggestedAmount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dueDate,invoiceDate,invoiceId,invoiceKind,invoiceNumber,outstandingAmount,const DeepCollectionEquality().hash(reasons),rejection,const DeepCollectionEquality().hash(rules),strength,suggestedAmount,totalAmount);

@override
String toString() {
  return 'CandidateView(dueDate: $dueDate, invoiceDate: $invoiceDate, invoiceId: $invoiceId, invoiceKind: $invoiceKind, invoiceNumber: $invoiceNumber, outstandingAmount: $outstandingAmount, reasons: $reasons, rejection: $rejection, rules: $rules, strength: $strength, suggestedAmount: $suggestedAmount, totalAmount: $totalAmount)';
}


}

/// @nodoc
abstract mixin class $CandidateViewCopyWith<$Res>  {
  factory $CandidateViewCopyWith(CandidateView value, $Res Function(CandidateView) _then) = _$CandidateViewCopyWithImpl;
@useResult
$Res call({
 String? dueDate, String? invoiceDate, String? invoiceId, String? invoiceKind, String? invoiceNumber, int? outstandingAmount, List<String>? reasons, RejectionView? rejection, List<CandidateViewRules>? rules, CandidateViewStrength? strength, int? suggestedAmount, int? totalAmount
});


$RejectionViewCopyWith<$Res>? get rejection;

}
/// @nodoc
class _$CandidateViewCopyWithImpl<$Res>
    implements $CandidateViewCopyWith<$Res> {
  _$CandidateViewCopyWithImpl(this._self, this._then);

  final CandidateView _self;
  final $Res Function(CandidateView) _then;

/// Create a copy of CandidateView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dueDate = freezed,Object? invoiceDate = freezed,Object? invoiceId = freezed,Object? invoiceKind = freezed,Object? invoiceNumber = freezed,Object? outstandingAmount = freezed,Object? reasons = freezed,Object? rejection = freezed,Object? rules = freezed,Object? strength = freezed,Object? suggestedAmount = freezed,Object? totalAmount = freezed,}) {
  return _then(_self.copyWith(
dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,invoiceDate: freezed == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceKind: freezed == invoiceKind ? _self.invoiceKind : invoiceKind // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,outstandingAmount: freezed == outstandingAmount ? _self.outstandingAmount : outstandingAmount // ignore: cast_nullable_to_non_nullable
as int?,reasons: freezed == reasons ? _self.reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>?,rejection: freezed == rejection ? _self.rejection : rejection // ignore: cast_nullable_to_non_nullable
as RejectionView?,rules: freezed == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<CandidateViewRules>?,strength: freezed == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as CandidateViewStrength?,suggestedAmount: freezed == suggestedAmount ? _self.suggestedAmount : suggestedAmount // ignore: cast_nullable_to_non_nullable
as int?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CandidateView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RejectionViewCopyWith<$Res>? get rejection {
    if (_self.rejection == null) {
    return null;
  }

  return $RejectionViewCopyWith<$Res>(_self.rejection!, (value) {
    return _then(_self.copyWith(rejection: value));
  });
}
}


/// Adds pattern-matching-related methods to [CandidateView].
extension CandidateViewPatterns on CandidateView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateView value)  $default,){
final _that = this;
switch (_that) {
case _CandidateView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateView value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? dueDate,  String? invoiceDate,  String? invoiceId,  String? invoiceKind,  String? invoiceNumber,  int? outstandingAmount,  List<String>? reasons,  RejectionView? rejection,  List<CandidateViewRules>? rules,  CandidateViewStrength? strength,  int? suggestedAmount,  int? totalAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateView() when $default != null:
return $default(_that.dueDate,_that.invoiceDate,_that.invoiceId,_that.invoiceKind,_that.invoiceNumber,_that.outstandingAmount,_that.reasons,_that.rejection,_that.rules,_that.strength,_that.suggestedAmount,_that.totalAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? dueDate,  String? invoiceDate,  String? invoiceId,  String? invoiceKind,  String? invoiceNumber,  int? outstandingAmount,  List<String>? reasons,  RejectionView? rejection,  List<CandidateViewRules>? rules,  CandidateViewStrength? strength,  int? suggestedAmount,  int? totalAmount)  $default,) {final _that = this;
switch (_that) {
case _CandidateView():
return $default(_that.dueDate,_that.invoiceDate,_that.invoiceId,_that.invoiceKind,_that.invoiceNumber,_that.outstandingAmount,_that.reasons,_that.rejection,_that.rules,_that.strength,_that.suggestedAmount,_that.totalAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? dueDate,  String? invoiceDate,  String? invoiceId,  String? invoiceKind,  String? invoiceNumber,  int? outstandingAmount,  List<String>? reasons,  RejectionView? rejection,  List<CandidateViewRules>? rules,  CandidateViewStrength? strength,  int? suggestedAmount,  int? totalAmount)?  $default,) {final _that = this;
switch (_that) {
case _CandidateView() when $default != null:
return $default(_that.dueDate,_that.invoiceDate,_that.invoiceId,_that.invoiceKind,_that.invoiceNumber,_that.outstandingAmount,_that.reasons,_that.rejection,_that.rules,_that.strength,_that.suggestedAmount,_that.totalAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CandidateView implements CandidateView {
  const _CandidateView({this.dueDate, this.invoiceDate, this.invoiceId, this.invoiceKind, this.invoiceNumber, this.outstandingAmount, final  List<String>? reasons, this.rejection, final  List<CandidateViewRules>? rules, this.strength, this.suggestedAmount, this.totalAmount}): _reasons = reasons,_rules = rules;
  factory _CandidateView.fromJson(Map<String, dynamic> json) => _$CandidateViewFromJson(json);

@override final  String? dueDate;
@override final  String? invoiceDate;
@override final  String? invoiceId;
@override final  String? invoiceKind;
/// <code>null</code> for an opening balance
@override final  String? invoiceNumber;
@override final  int? outstandingAmount;
 final  List<String>? _reasons;
@override List<String>? get reasons {
  final value = _reasons;
  if (value == null) return null;
  if (_reasons is EqualUnmodifiableListView) return _reasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// <code>null</code> unless the latest decision on it rejected it
@override final  RejectionView? rejection;
 final  List<CandidateViewRules>? _rules;
@override List<CandidateViewRules>? get rules {
  final value = _rules;
  if (value == null) return null;
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  CandidateViewStrength? strength;
/// what the rules suggest allocating; never more than the outstanding or the.
///                         record's unapplied amount.
@override final  int? suggestedAmount;
@override final  int? totalAmount;

/// Create a copy of CandidateView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateViewCopyWith<_CandidateView> get copyWith => __$CandidateViewCopyWithImpl<_CandidateView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CandidateViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateView&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.invoiceKind, invoiceKind) || other.invoiceKind == invoiceKind)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.outstandingAmount, outstandingAmount) || other.outstandingAmount == outstandingAmount)&&const DeepCollectionEquality().equals(other._reasons, _reasons)&&(identical(other.rejection, rejection) || other.rejection == rejection)&&const DeepCollectionEquality().equals(other._rules, _rules)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.suggestedAmount, suggestedAmount) || other.suggestedAmount == suggestedAmount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dueDate,invoiceDate,invoiceId,invoiceKind,invoiceNumber,outstandingAmount,const DeepCollectionEquality().hash(_reasons),rejection,const DeepCollectionEquality().hash(_rules),strength,suggestedAmount,totalAmount);

@override
String toString() {
  return 'CandidateView(dueDate: $dueDate, invoiceDate: $invoiceDate, invoiceId: $invoiceId, invoiceKind: $invoiceKind, invoiceNumber: $invoiceNumber, outstandingAmount: $outstandingAmount, reasons: $reasons, rejection: $rejection, rules: $rules, strength: $strength, suggestedAmount: $suggestedAmount, totalAmount: $totalAmount)';
}


}

/// @nodoc
abstract mixin class _$CandidateViewCopyWith<$Res> implements $CandidateViewCopyWith<$Res> {
  factory _$CandidateViewCopyWith(_CandidateView value, $Res Function(_CandidateView) _then) = __$CandidateViewCopyWithImpl;
@override @useResult
$Res call({
 String? dueDate, String? invoiceDate, String? invoiceId, String? invoiceKind, String? invoiceNumber, int? outstandingAmount, List<String>? reasons, RejectionView? rejection, List<CandidateViewRules>? rules, CandidateViewStrength? strength, int? suggestedAmount, int? totalAmount
});


@override $RejectionViewCopyWith<$Res>? get rejection;

}
/// @nodoc
class __$CandidateViewCopyWithImpl<$Res>
    implements _$CandidateViewCopyWith<$Res> {
  __$CandidateViewCopyWithImpl(this._self, this._then);

  final _CandidateView _self;
  final $Res Function(_CandidateView) _then;

/// Create a copy of CandidateView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dueDate = freezed,Object? invoiceDate = freezed,Object? invoiceId = freezed,Object? invoiceKind = freezed,Object? invoiceNumber = freezed,Object? outstandingAmount = freezed,Object? reasons = freezed,Object? rejection = freezed,Object? rules = freezed,Object? strength = freezed,Object? suggestedAmount = freezed,Object? totalAmount = freezed,}) {
  return _then(_CandidateView(
dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,invoiceDate: freezed == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as String?,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,invoiceKind: freezed == invoiceKind ? _self.invoiceKind : invoiceKind // ignore: cast_nullable_to_non_nullable
as String?,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,outstandingAmount: freezed == outstandingAmount ? _self.outstandingAmount : outstandingAmount // ignore: cast_nullable_to_non_nullable
as int?,reasons: freezed == reasons ? _self._reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>?,rejection: freezed == rejection ? _self.rejection : rejection // ignore: cast_nullable_to_non_nullable
as RejectionView?,rules: freezed == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<CandidateViewRules>?,strength: freezed == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as CandidateViewStrength?,suggestedAmount: freezed == suggestedAmount ? _self.suggestedAmount : suggestedAmount // ignore: cast_nullable_to_non_nullable
as int?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CandidateView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RejectionViewCopyWith<$Res>? get rejection {
    if (_self.rejection == null) {
    return null;
  }

  return $RejectionViewCopyWith<$Res>(_self.rejection!, (value) {
    return _then(_self.copyWith(rejection: value));
  });
}
}

// dart format on
