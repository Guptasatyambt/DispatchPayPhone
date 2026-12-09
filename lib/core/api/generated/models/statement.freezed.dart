// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Statement {

 int? get closingBalance; String? get customerId; String? get customerName; List<StatementEntry>? get entries;/// <code>null</code>: from the first entry (calendar date, yyyy-MM-dd)
 String? get from; int? get openingBalance; String? get to; int? get totalCredit; int? get totalDebit;
/// Create a copy of Statement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatementCopyWith<Statement> get copyWith => _$StatementCopyWithImpl<Statement>(this as Statement, _$identity);

  /// Serializes this Statement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Statement&&(identical(other.closingBalance, closingBalance) || other.closingBalance == closingBalance)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&const DeepCollectionEquality().equals(other.entries, entries)&&(identical(other.from, from) || other.from == from)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&(identical(other.to, to) || other.to == to)&&(identical(other.totalCredit, totalCredit) || other.totalCredit == totalCredit)&&(identical(other.totalDebit, totalDebit) || other.totalDebit == totalDebit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,closingBalance,customerId,customerName,const DeepCollectionEquality().hash(entries),from,openingBalance,to,totalCredit,totalDebit);

@override
String toString() {
  return 'Statement(closingBalance: $closingBalance, customerId: $customerId, customerName: $customerName, entries: $entries, from: $from, openingBalance: $openingBalance, to: $to, totalCredit: $totalCredit, totalDebit: $totalDebit)';
}


}

/// @nodoc
abstract mixin class $StatementCopyWith<$Res>  {
  factory $StatementCopyWith(Statement value, $Res Function(Statement) _then) = _$StatementCopyWithImpl;
@useResult
$Res call({
 int? closingBalance, String? customerId, String? customerName, List<StatementEntry>? entries, String? from, int? openingBalance, String? to, int? totalCredit, int? totalDebit
});




}
/// @nodoc
class _$StatementCopyWithImpl<$Res>
    implements $StatementCopyWith<$Res> {
  _$StatementCopyWithImpl(this._self, this._then);

  final Statement _self;
  final $Res Function(Statement) _then;

/// Create a copy of Statement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? closingBalance = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? entries = freezed,Object? from = freezed,Object? openingBalance = freezed,Object? to = freezed,Object? totalCredit = freezed,Object? totalDebit = freezed,}) {
  return _then(_self.copyWith(
closingBalance: freezed == closingBalance ? _self.closingBalance : closingBalance // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,entries: freezed == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<StatementEntry>?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,openingBalance: freezed == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as int?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,totalCredit: freezed == totalCredit ? _self.totalCredit : totalCredit // ignore: cast_nullable_to_non_nullable
as int?,totalDebit: freezed == totalDebit ? _self.totalDebit : totalDebit // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Statement].
extension StatementPatterns on Statement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Statement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Statement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Statement value)  $default,){
final _that = this;
switch (_that) {
case _Statement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Statement value)?  $default,){
final _that = this;
switch (_that) {
case _Statement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? closingBalance,  String? customerId,  String? customerName,  List<StatementEntry>? entries,  String? from,  int? openingBalance,  String? to,  int? totalCredit,  int? totalDebit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Statement() when $default != null:
return $default(_that.closingBalance,_that.customerId,_that.customerName,_that.entries,_that.from,_that.openingBalance,_that.to,_that.totalCredit,_that.totalDebit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? closingBalance,  String? customerId,  String? customerName,  List<StatementEntry>? entries,  String? from,  int? openingBalance,  String? to,  int? totalCredit,  int? totalDebit)  $default,) {final _that = this;
switch (_that) {
case _Statement():
return $default(_that.closingBalance,_that.customerId,_that.customerName,_that.entries,_that.from,_that.openingBalance,_that.to,_that.totalCredit,_that.totalDebit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? closingBalance,  String? customerId,  String? customerName,  List<StatementEntry>? entries,  String? from,  int? openingBalance,  String? to,  int? totalCredit,  int? totalDebit)?  $default,) {final _that = this;
switch (_that) {
case _Statement() when $default != null:
return $default(_that.closingBalance,_that.customerId,_that.customerName,_that.entries,_that.from,_that.openingBalance,_that.to,_that.totalCredit,_that.totalDebit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Statement implements Statement {
  const _Statement({this.closingBalance, this.customerId, this.customerName, final  List<StatementEntry>? entries, this.from, this.openingBalance, this.to, this.totalCredit, this.totalDebit}): _entries = entries;
  factory _Statement.fromJson(Map<String, dynamic> json) => _$StatementFromJson(json);

@override final  int? closingBalance;
@override final  String? customerId;
@override final  String? customerName;
 final  List<StatementEntry>? _entries;
@override List<StatementEntry>? get entries {
  final value = _entries;
  if (value == null) return null;
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// <code>null</code>: from the first entry (calendar date, yyyy-MM-dd)
@override final  String? from;
@override final  int? openingBalance;
@override final  String? to;
@override final  int? totalCredit;
@override final  int? totalDebit;

/// Create a copy of Statement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatementCopyWith<_Statement> get copyWith => __$StatementCopyWithImpl<_Statement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatementToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Statement&&(identical(other.closingBalance, closingBalance) || other.closingBalance == closingBalance)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&const DeepCollectionEquality().equals(other._entries, _entries)&&(identical(other.from, from) || other.from == from)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&(identical(other.to, to) || other.to == to)&&(identical(other.totalCredit, totalCredit) || other.totalCredit == totalCredit)&&(identical(other.totalDebit, totalDebit) || other.totalDebit == totalDebit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,closingBalance,customerId,customerName,const DeepCollectionEquality().hash(_entries),from,openingBalance,to,totalCredit,totalDebit);

@override
String toString() {
  return 'Statement(closingBalance: $closingBalance, customerId: $customerId, customerName: $customerName, entries: $entries, from: $from, openingBalance: $openingBalance, to: $to, totalCredit: $totalCredit, totalDebit: $totalDebit)';
}


}

/// @nodoc
abstract mixin class _$StatementCopyWith<$Res> implements $StatementCopyWith<$Res> {
  factory _$StatementCopyWith(_Statement value, $Res Function(_Statement) _then) = __$StatementCopyWithImpl;
@override @useResult
$Res call({
 int? closingBalance, String? customerId, String? customerName, List<StatementEntry>? entries, String? from, int? openingBalance, String? to, int? totalCredit, int? totalDebit
});




}
/// @nodoc
class __$StatementCopyWithImpl<$Res>
    implements _$StatementCopyWith<$Res> {
  __$StatementCopyWithImpl(this._self, this._then);

  final _Statement _self;
  final $Res Function(_Statement) _then;

/// Create a copy of Statement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? closingBalance = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? entries = freezed,Object? from = freezed,Object? openingBalance = freezed,Object? to = freezed,Object? totalCredit = freezed,Object? totalDebit = freezed,}) {
  return _then(_Statement(
closingBalance: freezed == closingBalance ? _self.closingBalance : closingBalance // ignore: cast_nullable_to_non_nullable
as int?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,entries: freezed == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<StatementEntry>?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,openingBalance: freezed == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as int?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,totalCredit: freezed == totalCredit ? _self.totalCredit : totalCredit // ignore: cast_nullable_to_non_nullable
as int?,totalDebit: freezed == totalDebit ? _self.totalDebit : totalDebit // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
