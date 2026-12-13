// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cheque_clear_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChequeClearRequest _$ChequeClearRequestFromJson(Map<String, dynamic> json) => _ChequeClearRequest(
  allocations: (json['allocations'] as List<dynamic>?)
      ?.map((e) => AllocationRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  bankReference: json['bankReference'] as String?,
  clearedOn: json['clearedOn'] as String?,
);

Map<String, dynamic> _$ChequeClearRequestToJson(_ChequeClearRequest instance) => <String, dynamic>{
  'allocations': instance.allocations,
  'bankReference': instance.bankReference,
  'clearedOn': instance.clearedOn,
};
