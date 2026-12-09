// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderView _$OrderViewFromJson(Map<String, dynamic> json) => _OrderView(
  cancellations: (json['cancellations'] as List<dynamic>?)
      ?.map((e) => OrderCancellationView.fromJson(e as Map<String, dynamic>))
      .toList(),
  charges: (json['charges'] as List<dynamic>?)
      ?.map((e) => OrderChargeView.fromJson(e as Map<String, dynamic>))
      .toList(),
  confirmedAt: json['confirmedAt'] == null
      ? null
      : DateTime.parse(json['confirmedAt'] as String),
  confirmedByMembershipId: json['confirmedByMembershipId'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  createdByMembershipId: json['createdByMembershipId'] as String?,
  customer: json['customer'] == null
      ? null
      : OrderCustomerRef.fromJson(json['customer'] as Map<String, dynamic>),
  dispatches: (json['dispatches'] as List<dynamic>?)
      ?.map((e) => OrderDispatchRef.fromJson(e as Map<String, dynamic>))
      .toList(),
  godownId: json['godownId'] as String?,
  godownName: json['godownName'] as String?,
  id: json['id'] as String?,
  lines: (json['lines'] as List<dynamic>?)
      ?.map((e) => OrderLineView.fromJson(e as Map<String, dynamic>))
      .toList(),
  note: json['note'] as String?,
  number: json['number'] as String?,
  promisedDate: json['promisedDate'] as String?,
  requestedDate: json['requestedDate'] as String?,
  revision: (json['revision'] as num?)?.toInt(),
  status: json['status'] == null
      ? null
      : OrderViewStatus.fromJson(json['status'] as String),
  totals: json['totals'] == null
      ? null
      : Totals.fromJson(json['totals'] as Map<String, dynamic>),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  updatedByMembershipId: json['updatedByMembershipId'] as String?,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$OrderViewToJson(_OrderView instance) =>
    <String, dynamic>{
      'cancellations': instance.cancellations,
      'charges': instance.charges,
      'confirmedAt': instance.confirmedAt?.toIso8601String(),
      'confirmedByMembershipId': instance.confirmedByMembershipId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdByMembershipId': instance.createdByMembershipId,
      'customer': instance.customer,
      'dispatches': instance.dispatches,
      'godownId': instance.godownId,
      'godownName': instance.godownName,
      'id': instance.id,
      'lines': instance.lines,
      'note': instance.note,
      'number': instance.number,
      'promisedDate': instance.promisedDate,
      'requestedDate': instance.requestedDate,
      'revision': instance.revision,
      'status': instance.status,
      'totals': instance.totals,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'updatedByMembershipId': instance.updatedByMembershipId,
      'version': instance.version,
    };
