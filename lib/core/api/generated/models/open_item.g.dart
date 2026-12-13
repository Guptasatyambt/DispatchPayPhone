// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OpenItem _$OpenItemFromJson(Map<String, dynamic> json) => _OpenItem(
  candidates: (json['candidates'] as List<dynamic>?)
      ?.map((e) => Candidate.fromJson(e as Map<String, dynamic>))
      .toList(),
  field: json['field'] as String?,
  fromCheck: json['fromCheck'] as bool?,
  kind: json['kind'] as String?,
  mention: json['mention'] as String?,
  reason: json['reason'] as String?,
  suggested: json['suggested'] as String?,
);

Map<String, dynamic> _$OpenItemToJson(_OpenItem instance) => <String, dynamic>{
  'candidates': instance.candidates,
  'field': instance.field,
  'fromCheck': instance.fromCheck,
  'kind': instance.kind,
  'mention': instance.mention,
  'reason': instance.reason,
  'suggested': instance.suggested,
};
