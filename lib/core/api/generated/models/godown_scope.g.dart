// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'godown_scope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GodownScope _$GodownScopeFromJson(Map<String, dynamic> json) => _GodownScope(
  all: json['all'] as bool?,
  godownIds: (json['godownIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$GodownScopeToJson(_GodownScope instance) =>
    <String, dynamic>{'all': instance.all, 'godownIds': instance.godownIds};
