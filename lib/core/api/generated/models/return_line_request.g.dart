// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_line_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnLineRequest _$ReturnLineRequestFromJson(Map<String, dynamic> json) =>
    _ReturnLineRequest(
      dispatchLineId: json['dispatchLineId'] as String?,
      quantity: json['quantity'] as String?,
    );

Map<String, dynamic> _$ReturnLineRequestToJson(_ReturnLineRequest instance) =>
    <String, dynamic>{
      'dispatchLineId': instance.dispatchLineId,
      'quantity': instance.quantity,
    };
