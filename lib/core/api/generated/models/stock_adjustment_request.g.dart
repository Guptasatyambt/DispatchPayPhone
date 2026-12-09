// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_adjustment_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockAdjustmentRequest _$StockAdjustmentRequestFromJson(
  Map<String, dynamic> json,
) => _StockAdjustmentRequest(
  godownId: json['godownId'] as String,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => StockLineRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  reason: json['reason'] as String,
  note: json['note'] as String?,
);

Map<String, dynamic> _$StockAdjustmentRequestToJson(
  _StockAdjustmentRequest instance,
) => <String, dynamic>{
  'godownId': instance.godownId,
  'lines': instance.lines,
  'reason': instance.reason,
  'note': instance.note,
};
