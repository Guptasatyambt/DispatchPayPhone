// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DispatchView _$DispatchViewFromJson(Map<String, dynamic> json) =>
    _DispatchView(
      cancellation: json['cancellation'] == null
          ? null
          : DispatchCancellationView.fromJson(
              json['cancellation'] as Map<String, dynamic>,
            ),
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
          : DispatchCustomerRef.fromJson(
              json['customer'] as Map<String, dynamic>,
            ),
      dispatchDate: json['dispatchDate'] as String?,
      driverName: json['driverName'] as String?,
      driverPhone: json['driverPhone'] as String?,
      godownId: json['godownId'] as String?,
      godownName: json['godownName'] as String?,
      history: (json['history'] as List<dynamic>?)
          ?.map((e) => AuditSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as String?,
      lines: (json['lines'] as List<dynamic>?)
          ?.map((e) => DispatchLineView.fromJson(e as Map<String, dynamic>))
          .toList(),
      note: json['note'] as String?,
      number: json['number'] as String?,
      orderId: json['orderId'] as String?,
      orderNumber: json['orderNumber'] as String?,
      returns: (json['returns'] as List<dynamic>?)
          ?.map((e) => ReturnRef.fromJson(e as Map<String, dynamic>))
          .toList(),
      reversals: (json['reversals'] as List<dynamic>?)
          ?.map((e) => ReversalView.fromJson(e as Map<String, dynamic>))
          .toList(),
      reversibleUntil: json['reversibleUntil'] == null
          ? null
          : DateTime.parse(json['reversibleUntil'] as String),
      status: json['status'] == null
          ? null
          : DispatchViewStatus.fromJson(json['status'] as String),
      transportReference: json['transportReference'] as String?,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      updatedByMembershipId: json['updatedByMembershipId'] as String?,
      vehicleNumber: json['vehicleNumber'] as String?,
      version: (json['version'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DispatchViewToJson(_DispatchView instance) =>
    <String, dynamic>{
      'cancellation': instance.cancellation,
      'confirmedAt': instance.confirmedAt?.toIso8601String(),
      'confirmedByMembershipId': instance.confirmedByMembershipId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdByMembershipId': instance.createdByMembershipId,
      'customer': instance.customer,
      'dispatchDate': instance.dispatchDate,
      'driverName': instance.driverName,
      'driverPhone': instance.driverPhone,
      'godownId': instance.godownId,
      'godownName': instance.godownName,
      'history': instance.history,
      'id': instance.id,
      'lines': instance.lines,
      'note': instance.note,
      'number': instance.number,
      'orderId': instance.orderId,
      'orderNumber': instance.orderNumber,
      'returns': instance.returns,
      'reversals': instance.reversals,
      'reversibleUntil': instance.reversibleUntil?.toIso8601String(),
      'status': instance.status,
      'transportReference': instance.transportReference,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'updatedByMembershipId': instance.updatedByMembershipId,
      'vehicleNumber': instance.vehicleNumber,
      'version': instance.version,
    };
