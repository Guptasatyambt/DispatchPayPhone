// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreditView _$CreditViewFromJson(Map<String, dynamic> json) => _CreditView(
  amount: (json['amount'] as num?)?.toInt(),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  createdByMembershipId: json['createdByMembershipId'] as String?,
  customer: json['customer'] == null ? null : CreditCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  date: json['date'] as String?,
  decidedAt: json['decidedAt'] == null ? null : DateTime.parse(json['decidedAt'] as String),
  decidedByMembershipId: json['decidedByMembershipId'] as String?,
  decisionNote: json['decisionNote'] as String?,
  id: json['id'] as String?,
  invoiceId: json['invoiceId'] as String?,
  invoiceNumber: json['invoiceNumber'] as String?,
  kind: json['kind'] == null ? null : CreditViewKind.fromJson(json['kind'] as String),
  lines: (json['lines'] as List<dynamic>?)?.map((e) => CreditLineView.fromJson(e as Map<String, dynamic>)).toList(),
  note: json['note'] as String?,
  number: json['number'] as String?,
  returnId: json['returnId'] as String?,
  source: json['source'] as String?,
  status: json['status'] == null ? null : CreditViewStatus.fromJson(json['status'] as String),
  type: json['type'] as String?,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$CreditViewToJson(_CreditView instance) => <String, dynamic>{
  'amount': instance.amount,
  'createdAt': instance.createdAt?.toIso8601String(),
  'createdByMembershipId': instance.createdByMembershipId,
  'customer': instance.customer,
  'date': instance.date,
  'decidedAt': instance.decidedAt?.toIso8601String(),
  'decidedByMembershipId': instance.decidedByMembershipId,
  'decisionNote': instance.decisionNote,
  'id': instance.id,
  'invoiceId': instance.invoiceId,
  'invoiceNumber': instance.invoiceNumber,
  'kind': instance.kind,
  'lines': instance.lines,
  'note': instance.note,
  'number': instance.number,
  'returnId': instance.returnId,
  'source': instance.source,
  'status': instance.status,
  'type': instance.type,
  'version': instance.version,
};
