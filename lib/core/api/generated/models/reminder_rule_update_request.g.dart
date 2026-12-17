// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_rule_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReminderRuleUpdateRequest _$ReminderRuleUpdateRequestFromJson(Map<String, dynamic> json) => _ReminderRuleUpdateRequest(
  active: json['active'] as bool?,
  minAmount: (json['minAmount'] as num?)?.toInt(),
  name: json['name'] as String?,
  offsets: (json['offsets'] as List<dynamic>?)?.map((e) => (e as num).toInt()).toList(),
  templateId: json['templateId'] as String?,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$ReminderRuleUpdateRequestToJson(_ReminderRuleUpdateRequest instance) => <String, dynamic>{
  'active': instance.active,
  'minAmount': instance.minAmount,
  'name': instance.name,
  'offsets': instance.offsets,
  'templateId': instance.templateId,
  'version': instance.version,
};
