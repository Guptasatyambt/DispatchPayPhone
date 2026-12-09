// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderSummary _$OrderSummaryFromJson(Map<String, dynamic> json) =>
    _OrderSummary(
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      customer: json['customer'] == null
          ? null
          : OrderCustomerRef.fromJson(json['customer'] as Map<String, dynamic>),
      godownId: json['godownId'] as String?,
      godownName: json['godownName'] as String?,
      id: json['id'] as String?,
      lineCount: (json['lineCount'] as num?)?.toInt(),
      number: json['number'] as String?,
      promisedDate: json['promisedDate'] as String?,
      requestedDate: json['requestedDate'] as String?,
      status: json['status'] == null
          ? null
          : OrderSummaryStatus.fromJson(json['status'] as String),
      total: (json['total'] as num?)?.toInt(),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      version: (json['version'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OrderSummaryToJson(_OrderSummary instance) =>
    <String, dynamic>{
      'createdAt': instance.createdAt?.toIso8601String(),
      'customer': instance.customer,
      'godownId': instance.godownId,
      'godownName': instance.godownName,
      'id': instance.id,
      'lineCount': instance.lineCount,
      'number': instance.number,
      'promisedDate': instance.promisedDate,
      'requestedDate': instance.requestedDate,
      'status': instance.status,
      'total': instance.total,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'version': instance.version,
    };
