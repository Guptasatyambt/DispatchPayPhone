// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'proposal_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProposalView {

 DateTime? get createdAt;/// echo it with <code>revision</code> to confirm
 String? get hash; String? get intent; String? get modelVersion; List<OpenItem>? get openItems; String? get promptVersion; String? get provider;/// no open items left (for a query: answered)
 bool? get readyToConfirm; int? get revision; Map<String, Slot>? get slots;
/// Create a copy of ProposalView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProposalViewCopyWith<ProposalView> get copyWith => _$ProposalViewCopyWithImpl<ProposalView>(this as ProposalView, _$identity);

  /// Serializes this ProposalView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProposalView&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.intent, intent) || other.intent == intent)&&(identical(other.modelVersion, modelVersion) || other.modelVersion == modelVersion)&&const DeepCollectionEquality().equals(other.openItems, openItems)&&(identical(other.promptVersion, promptVersion) || other.promptVersion == promptVersion)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.readyToConfirm, readyToConfirm) || other.readyToConfirm == readyToConfirm)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other.slots, slots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,hash,intent,modelVersion,const DeepCollectionEquality().hash(openItems),promptVersion,provider,readyToConfirm,revision,const DeepCollectionEquality().hash(slots));

@override
String toString() {
  return 'ProposalView(createdAt: $createdAt, hash: $hash, intent: $intent, modelVersion: $modelVersion, openItems: $openItems, promptVersion: $promptVersion, provider: $provider, readyToConfirm: $readyToConfirm, revision: $revision, slots: $slots)';
}


}

/// @nodoc
abstract mixin class $ProposalViewCopyWith<$Res>  {
  factory $ProposalViewCopyWith(ProposalView value, $Res Function(ProposalView) _then) = _$ProposalViewCopyWithImpl;
@useResult
$Res call({
 DateTime? createdAt, String? hash, String? intent, String? modelVersion, List<OpenItem>? openItems, String? promptVersion, String? provider, bool? readyToConfirm, int? revision, Map<String, Slot>? slots
});




}
/// @nodoc
class _$ProposalViewCopyWithImpl<$Res>
    implements $ProposalViewCopyWith<$Res> {
  _$ProposalViewCopyWithImpl(this._self, this._then);

  final ProposalView _self;
  final $Res Function(ProposalView) _then;

/// Create a copy of ProposalView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createdAt = freezed,Object? hash = freezed,Object? intent = freezed,Object? modelVersion = freezed,Object? openItems = freezed,Object? promptVersion = freezed,Object? provider = freezed,Object? readyToConfirm = freezed,Object? revision = freezed,Object? slots = freezed,}) {
  return _then(_self.copyWith(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,hash: freezed == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String?,intent: freezed == intent ? _self.intent : intent // ignore: cast_nullable_to_non_nullable
as String?,modelVersion: freezed == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String?,openItems: freezed == openItems ? _self.openItems : openItems // ignore: cast_nullable_to_non_nullable
as List<OpenItem>?,promptVersion: freezed == promptVersion ? _self.promptVersion : promptVersion // ignore: cast_nullable_to_non_nullable
as String?,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,readyToConfirm: freezed == readyToConfirm ? _self.readyToConfirm : readyToConfirm // ignore: cast_nullable_to_non_nullable
as bool?,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int?,slots: freezed == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as Map<String, Slot>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProposalView].
extension ProposalViewPatterns on ProposalView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProposalView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProposalView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProposalView value)  $default,){
final _that = this;
switch (_that) {
case _ProposalView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProposalView value)?  $default,){
final _that = this;
switch (_that) {
case _ProposalView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? createdAt,  String? hash,  String? intent,  String? modelVersion,  List<OpenItem>? openItems,  String? promptVersion,  String? provider,  bool? readyToConfirm,  int? revision,  Map<String, Slot>? slots)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProposalView() when $default != null:
return $default(_that.createdAt,_that.hash,_that.intent,_that.modelVersion,_that.openItems,_that.promptVersion,_that.provider,_that.readyToConfirm,_that.revision,_that.slots);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? createdAt,  String? hash,  String? intent,  String? modelVersion,  List<OpenItem>? openItems,  String? promptVersion,  String? provider,  bool? readyToConfirm,  int? revision,  Map<String, Slot>? slots)  $default,) {final _that = this;
switch (_that) {
case _ProposalView():
return $default(_that.createdAt,_that.hash,_that.intent,_that.modelVersion,_that.openItems,_that.promptVersion,_that.provider,_that.readyToConfirm,_that.revision,_that.slots);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? createdAt,  String? hash,  String? intent,  String? modelVersion,  List<OpenItem>? openItems,  String? promptVersion,  String? provider,  bool? readyToConfirm,  int? revision,  Map<String, Slot>? slots)?  $default,) {final _that = this;
switch (_that) {
case _ProposalView() when $default != null:
return $default(_that.createdAt,_that.hash,_that.intent,_that.modelVersion,_that.openItems,_that.promptVersion,_that.provider,_that.readyToConfirm,_that.revision,_that.slots);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProposalView implements ProposalView {
  const _ProposalView({this.createdAt, this.hash, this.intent, this.modelVersion, final  List<OpenItem>? openItems, this.promptVersion, this.provider, this.readyToConfirm, this.revision, final  Map<String, Slot>? slots}): _openItems = openItems,_slots = slots;
  factory _ProposalView.fromJson(Map<String, dynamic> json) => _$ProposalViewFromJson(json);

@override final  DateTime? createdAt;
/// echo it with <code>revision</code> to confirm
@override final  String? hash;
@override final  String? intent;
@override final  String? modelVersion;
 final  List<OpenItem>? _openItems;
@override List<OpenItem>? get openItems {
  final value = _openItems;
  if (value == null) return null;
  if (_openItems is EqualUnmodifiableListView) return _openItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? promptVersion;
@override final  String? provider;
/// no open items left (for a query: answered)
@override final  bool? readyToConfirm;
@override final  int? revision;
 final  Map<String, Slot>? _slots;
@override Map<String, Slot>? get slots {
  final value = _slots;
  if (value == null) return null;
  if (_slots is EqualUnmodifiableMapView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ProposalView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProposalViewCopyWith<_ProposalView> get copyWith => __$ProposalViewCopyWithImpl<_ProposalView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProposalViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProposalView&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.intent, intent) || other.intent == intent)&&(identical(other.modelVersion, modelVersion) || other.modelVersion == modelVersion)&&const DeepCollectionEquality().equals(other._openItems, _openItems)&&(identical(other.promptVersion, promptVersion) || other.promptVersion == promptVersion)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.readyToConfirm, readyToConfirm) || other.readyToConfirm == readyToConfirm)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other._slots, _slots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdAt,hash,intent,modelVersion,const DeepCollectionEquality().hash(_openItems),promptVersion,provider,readyToConfirm,revision,const DeepCollectionEquality().hash(_slots));

@override
String toString() {
  return 'ProposalView(createdAt: $createdAt, hash: $hash, intent: $intent, modelVersion: $modelVersion, openItems: $openItems, promptVersion: $promptVersion, provider: $provider, readyToConfirm: $readyToConfirm, revision: $revision, slots: $slots)';
}


}

/// @nodoc
abstract mixin class _$ProposalViewCopyWith<$Res> implements $ProposalViewCopyWith<$Res> {
  factory _$ProposalViewCopyWith(_ProposalView value, $Res Function(_ProposalView) _then) = __$ProposalViewCopyWithImpl;
@override @useResult
$Res call({
 DateTime? createdAt, String? hash, String? intent, String? modelVersion, List<OpenItem>? openItems, String? promptVersion, String? provider, bool? readyToConfirm, int? revision, Map<String, Slot>? slots
});




}
/// @nodoc
class __$ProposalViewCopyWithImpl<$Res>
    implements _$ProposalViewCopyWith<$Res> {
  __$ProposalViewCopyWithImpl(this._self, this._then);

  final _ProposalView _self;
  final $Res Function(_ProposalView) _then;

/// Create a copy of ProposalView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createdAt = freezed,Object? hash = freezed,Object? intent = freezed,Object? modelVersion = freezed,Object? openItems = freezed,Object? promptVersion = freezed,Object? provider = freezed,Object? readyToConfirm = freezed,Object? revision = freezed,Object? slots = freezed,}) {
  return _then(_ProposalView(
createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,hash: freezed == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String?,intent: freezed == intent ? _self.intent : intent // ignore: cast_nullable_to_non_nullable
as String?,modelVersion: freezed == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String?,openItems: freezed == openItems ? _self._openItems : openItems // ignore: cast_nullable_to_non_nullable
as List<OpenItem>?,promptVersion: freezed == promptVersion ? _self.promptVersion : promptVersion // ignore: cast_nullable_to_non_nullable
as String?,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,readyToConfirm: freezed == readyToConfirm ? _self.readyToConfirm : readyToConfirm // ignore: cast_nullable_to_non_nullable
as bool?,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int?,slots: freezed == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as Map<String, Slot>?,
  ));
}


}

// dart format on
