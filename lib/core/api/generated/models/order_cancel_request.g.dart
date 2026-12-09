// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_cancel_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderCancelRequest _$OrderCancelRequestFromJson(Map<String, dynamic> json) =>
    _OrderCancelRequest(
      lines: (json['lines'] as List<dynamic>?)
          ?.map((e) => QuantityRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      note: json['note'] as String?,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$OrderCancelRequestToJson(_OrderCancelRequest instance) =>
    <String, dynamic>{
      'lines': instance.lines,
      'note': instance.note,
      'reason': instance.reason,
    };
