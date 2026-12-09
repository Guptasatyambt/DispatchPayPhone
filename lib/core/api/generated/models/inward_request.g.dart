// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inward_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InwardRequest _$InwardRequestFromJson(Map<String, dynamic> json) =>
    _InwardRequest(
      godownId: json['godownId'] as String,
      lines: (json['lines'] as List<dynamic>)
          .map((e) => StockLineRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      note: json['note'] as String?,
      reference: json['reference'] as String?,
      source: json['source'] as String?,
    );

Map<String, dynamic> _$InwardRequestToJson(_InwardRequest instance) =>
    <String, dynamic>{
      'godownId': instance.godownId,
      'lines': instance.lines,
      'note': instance.note,
      'reference': instance.reference,
      'source': instance.source,
    };
