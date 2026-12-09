// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnView _$ReturnViewFromJson(Map<String, dynamic> json) => _ReturnView(
  creditNoteDecision: json['creditNoteDecision'] == null
      ? null
      : ReturnViewCreditNoteDecision.fromJson(
          json['creditNoteDecision'] as String,
        ),
  customer: json['customer'] == null
      ? null
      : ReturnCustomerRef.fromJson(json['customer'] as Map<String, dynamic>),
  dispatch: json['dispatch'] == null
      ? null
      : ReturnDispatchRef.fromJson(json['dispatch'] as Map<String, dynamic>),
  godownId: json['godownId'] as String?,
  godownName: json['godownName'] as String?,
  history: (json['history'] as List<dynamic>?)
      ?.map((e) => AuditSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
  id: json['id'] as String?,
  inspectedAt: json['inspectedAt'] == null
      ? null
      : DateTime.parse(json['inspectedAt'] as String),
  inspectedByMembershipId: json['inspectedByMembershipId'] as String?,
  inspectionNote: json['inspectionNote'] as String?,
  lines: (json['lines'] as List<dynamic>?)
      ?.map((e) => ReturnLineView.fromJson(e as Map<String, dynamic>))
      .toList(),
  note: json['note'] as String?,
  number: json['number'] as String?,
  receivedAt: json['receivedAt'] == null
      ? null
      : DateTime.parse(json['receivedAt'] as String),
  receivedByMembershipId: json['receivedByMembershipId'] as String?,
  status: json['status'] == null
      ? null
      : ReturnViewStatus.fromJson(json['status'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$ReturnViewToJson(_ReturnView instance) =>
    <String, dynamic>{
      'creditNoteDecision': instance.creditNoteDecision,
      'customer': instance.customer,
      'dispatch': instance.dispatch,
      'godownId': instance.godownId,
      'godownName': instance.godownName,
      'history': instance.history,
      'id': instance.id,
      'inspectedAt': instance.inspectedAt?.toIso8601String(),
      'inspectedByMembershipId': instance.inspectedByMembershipId,
      'inspectionNote': instance.inspectionNote,
      'lines': instance.lines,
      'note': instance.note,
      'number': instance.number,
      'receivedAt': instance.receivedAt?.toIso8601String(),
      'receivedByMembershipId': instance.receivedByMembershipId,
      'status': instance.status,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'version': instance.version,
    };
