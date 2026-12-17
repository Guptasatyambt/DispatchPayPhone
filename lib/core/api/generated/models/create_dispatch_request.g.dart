// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_dispatch_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateDispatchRequest _$CreateDispatchRequestFromJson(Map<String, dynamic> json) => _CreateDispatchRequest(
  customerId: json['customerId'] as String?,
  dispatchDate: json['dispatchDate'] as String?,
  driverName: json['driverName'] as String?,
  driverPhone: json['driverPhone'] as String?,
  godownId: json['godownId'] as String?,
  id: json['id'] as String?,
  lines: (json['lines'] as List<dynamic>?)
      ?.map((e) => DispatchLineRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  note: json['note'] as String?,
  orderId: json['orderId'] as String?,
  transportReference: json['transportReference'] as String?,
  vehicleNumber: json['vehicleNumber'] as String?,
);

Map<String, dynamic> _$CreateDispatchRequestToJson(_CreateDispatchRequest instance) => <String, dynamic>{
  'customerId': instance.customerId,
  'dispatchDate': instance.dispatchDate,
  'driverName': instance.driverName,
  'driverPhone': instance.driverPhone,
  'godownId': instance.godownId,
  'id': instance.id,
  'lines': instance.lines,
  'note': instance.note,
  'orderId': instance.orderId,
  'transportReference': instance.transportReference,
  'vehicleNumber': instance.vehicleNumber,
};
