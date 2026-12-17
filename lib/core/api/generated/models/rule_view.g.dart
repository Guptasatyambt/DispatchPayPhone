// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RuleView _$RuleViewFromJson(Map<String, dynamic> json) => _RuleView(
  active: json['active'] as bool?,
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  id: json['id'] as String?,
  managedByMembershipId: json['managedByMembershipId'] as String?,
  minAmount: (json['minAmount'] as num?)?.toInt(),
  name: json['name'] as String?,
  offsets: (json['offsets'] as List<dynamic>?)?.map((e) => (e as num).toInt()).toList(),
  templateId: json['templateId'] as String?,
  updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$RuleViewToJson(_RuleView instance) => <String, dynamic>{
  'active': instance.active,
  'createdAt': instance.createdAt?.toIso8601String(),
  'id': instance.id,
  'managedByMembershipId': instance.managedByMembershipId,
  'minAmount': instance.minAmount,
  'name': instance.name,
  'offsets': instance.offsets,
  'templateId': instance.templateId,
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'version': instance.version,
};
