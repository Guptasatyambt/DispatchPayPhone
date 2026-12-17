// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_rule_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReminderRuleRequest _$ReminderRuleRequestFromJson(Map<String, dynamic> json) => _ReminderRuleRequest(
  active: json['active'] as bool?,
  minAmount: (json['minAmount'] as num?)?.toInt(),
  name: json['name'] as String?,
  offsets: (json['offsets'] as List<dynamic>?)?.map((e) => (e as num).toInt()).toList(),
  templateId: json['templateId'] as String?,
);

Map<String, dynamic> _$ReminderRuleRequestToJson(_ReminderRuleRequest instance) => <String, dynamic>{
  'active': instance.active,
  'minAmount': instance.minAmount,
  'name': instance.name,
  'offsets': instance.offsets,
  'templateId': instance.templateId,
};
