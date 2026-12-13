// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'proposal_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProposalView _$ProposalViewFromJson(Map<String, dynamic> json) => _ProposalView(
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  hash: json['hash'] as String?,
  intent: json['intent'] as String?,
  modelVersion: json['modelVersion'] as String?,
  openItems: (json['openItems'] as List<dynamic>?)?.map((e) => OpenItem.fromJson(e as Map<String, dynamic>)).toList(),
  promptVersion: json['promptVersion'] as String?,
  provider: json['provider'] as String?,
  readyToConfirm: json['readyToConfirm'] as bool?,
  revision: (json['revision'] as num?)?.toInt(),
  slots: (json['slots'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, Slot.fromJson(e as Map<String, dynamic>))),
);

Map<String, dynamic> _$ProposalViewToJson(_ProposalView instance) => <String, dynamic>{
  'createdAt': instance.createdAt?.toIso8601String(),
  'hash': instance.hash,
  'intent': instance.intent,
  'modelVersion': instance.modelVersion,
  'openItems': instance.openItems,
  'promptVersion': instance.promptVersion,
  'provider': instance.provider,
  'readyToConfirm': instance.readyToConfirm,
  'revision': instance.revision,
  'slots': instance.slots,
};
