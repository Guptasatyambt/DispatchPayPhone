// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DispatchSummary _$DispatchSummaryFromJson(Map<String, dynamic> json) =>
    _DispatchSummary(
      confirmedAt: json['confirmedAt'] == null
          ? null
          : DateTime.parse(json['confirmedAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      customer: json['customer'] == null
          ? null
          : DispatchCustomerRef.fromJson(
              json['customer'] as Map<String, dynamic>,
            ),
      dispatchDate: json['dispatchDate'] as String?,
      godownId: json['godownId'] as String?,
      godownName: json['godownName'] as String?,
      id: json['id'] as String?,
      lineCount: (json['lineCount'] as num?)?.toInt(),
      number: json['number'] as String?,
      orderId: json['orderId'] as String?,
      orderNumber: json['orderNumber'] as String?,
      status: json['status'] == null
          ? null
          : DispatchSummaryStatus.fromJson(json['status'] as String),
      version: (json['version'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DispatchSummaryToJson(_DispatchSummary instance) =>
    <String, dynamic>{
      'confirmedAt': instance.confirmedAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'customer': instance.customer,
      'dispatchDate': instance.dispatchDate,
      'godownId': instance.godownId,
      'godownName': instance.godownName,
      'id': instance.id,
      'lineCount': instance.lineCount,
      'number': instance.number,
      'orderId': instance.orderId,
      'orderNumber': instance.orderNumber,
      'status': instance.status,
      'version': instance.version,
    };
