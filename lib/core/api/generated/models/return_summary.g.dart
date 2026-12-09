// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnSummary _$ReturnSummaryFromJson(
  Map<String, dynamic> json,
) => _ReturnSummary(
  creditNoteDecision: json['creditNoteDecision'] == null
      ? null
      : ReturnSummaryCreditNoteDecision.fromJson(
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
  id: json['id'] as String?,
  inspectedAt: json['inspectedAt'] == null
      ? null
      : DateTime.parse(json['inspectedAt'] as String),
  lineCount: (json['lineCount'] as num?)?.toInt(),
  number: json['number'] as String?,
  receivedAt: json['receivedAt'] == null
      ? null
      : DateTime.parse(json['receivedAt'] as String),
  status: json['status'] == null
      ? null
      : ReturnSummaryStatus.fromJson(json['status'] as String),
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$ReturnSummaryToJson(_ReturnSummary instance) =>
    <String, dynamic>{
      'creditNoteDecision': instance.creditNoteDecision,
      'customer': instance.customer,
      'dispatch': instance.dispatch,
      'godownId': instance.godownId,
      'godownName': instance.godownName,
      'id': instance.id,
      'inspectedAt': instance.inspectedAt?.toIso8601String(),
      'lineCount': instance.lineCount,
      'number': instance.number,
      'receivedAt': instance.receivedAt?.toIso8601String(),
      'status': instance.status,
      'version': instance.version,
    };
