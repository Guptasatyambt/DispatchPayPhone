// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inspection_line_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InspectionLineRequest _$InspectionLineRequestFromJson(
  Map<String, dynamic> json,
) => _InspectionLineRequest(
  restockQuantity: json['restockQuantity'] as String?,
  returnLineId: json['returnLineId'] as String?,
  writeOffReason: json['writeOffReason'] as String?,
);

Map<String, dynamic> _$InspectionLineRequestToJson(
  _InspectionLineRequest instance,
) => <String, dynamic>{
  'restockQuantity': instance.restockQuantity,
  'returnLineId': instance.returnLineId,
  'writeOffReason': instance.writeOffReason,
};
