// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sms_delivery_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SmsDeliveryView _$SmsDeliveryViewFromJson(Map<String, dynamic> json) => _SmsDeliveryView(
  attemptLog: (json['attemptLog'] as List<dynamic>?)
      ?.map((e) => AttemptView.fromJson(e as Map<String, dynamic>))
      .toList(),
  attempts: (json['attempts'] as num?)?.toInt(),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  customerId: json['customerId'] as String?,
  customerName: json['customerName'] as String?,
  id: json['id'] as String?,
  invoiceId: json['invoiceId'] as String?,
  invoiceNumber: json['invoiceNumber'] as String?,
  lastError: json['lastError'] as String?,
  nextAttemptAt: json['nextAttemptAt'] == null ? null : DateTime.parse(json['nextAttemptAt'] as String),
  offsetDays: (json['offsetDays'] as num?)?.toInt(),
  phone: json['phone'] as String?,
  plannedFor: json['plannedFor'] as String?,
  providerMessageId: json['providerMessageId'] as String?,
  providerStatus: json['providerStatus'] as String?,
  reason: json['reason'] as String?,
  ruleId: json['ruleId'] as String?,
  ruleName: json['ruleName'] as String?,
  sentAt: json['sentAt'] == null ? null : DateTime.parse(json['sentAt'] as String),
  status: json['status'] == null ? null : SmsDeliveryViewStatus.fromJson(json['status'] as String),
  updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$SmsDeliveryViewToJson(_SmsDeliveryView instance) => <String, dynamic>{
  'attemptLog': instance.attemptLog,
  'attempts': instance.attempts,
  'createdAt': instance.createdAt?.toIso8601String(),
  'customerId': instance.customerId,
  'customerName': instance.customerName,
  'id': instance.id,
  'invoiceId': instance.invoiceId,
  'invoiceNumber': instance.invoiceNumber,
  'lastError': instance.lastError,
  'nextAttemptAt': instance.nextAttemptAt?.toIso8601String(),
  'offsetDays': instance.offsetDays,
  'phone': instance.phone,
  'plannedFor': instance.plannedFor,
  'providerMessageId': instance.providerMessageId,
  'providerStatus': instance.providerStatus,
  'reason': instance.reason,
  'ruleId': instance.ruleId,
  'ruleName': instance.ruleName,
  'sentAt': instance.sentAt?.toIso8601String(),
  'status': instance.status,
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
