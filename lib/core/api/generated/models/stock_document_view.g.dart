// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_document_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockDocumentView _$StockDocumentViewFromJson(Map<String, dynamic> json) =>
    _StockDocumentView(
      createdByMembershipId: json['createdByMembershipId'] as String?,
      godownId: json['godownId'] as String?,
      id: json['id'] as String?,
      lines: (json['lines'] as List<dynamic>?)
          ?.map((e) => DocumentLineView.fromJson(e as Map<String, dynamic>))
          .toList(),
      note: json['note'] as String?,
      postedAt: json['postedAt'] == null
          ? null
          : DateTime.parse(json['postedAt'] as String),
      reason: json['reason'] == null
          ? null
          : StockDocumentViewReason.fromJson(json['reason'] as String),
      reference: json['reference'] as String?,
      type: json['type'] == null
          ? null
          : StockDocumentViewType.fromJson(json['type'] as String),
    );

Map<String, dynamic> _$StockDocumentViewToJson(_StockDocumentView instance) =>
    <String, dynamic>{
      'createdByMembershipId': instance.createdByMembershipId,
      'godownId': instance.godownId,
      'id': instance.id,
      'lines': instance.lines,
      'note': instance.note,
      'postedAt': instance.postedAt?.toIso8601String(),
      'reason': instance.reason,
      'reference': instance.reference,
      'type': instance.type,
    };
