// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocate_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllocateRequest _$AllocateRequestFromJson(Map<String, dynamic> json) => _AllocateRequest(
  allocatedOn: json['allocatedOn'] as String?,
  allocations: (json['allocations'] as List<dynamic>?)
      ?.map((e) => AllocationRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  note: json['note'] as String?,
);

Map<String, dynamic> _$AllocateRequestToJson(_AllocateRequest instance) => <String, dynamic>{
  'allocatedOn': instance.allocatedOn,
  'allocations': instance.allocations,
  'note': instance.note,
};
