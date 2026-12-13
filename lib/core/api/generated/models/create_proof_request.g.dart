// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_proof_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateProofRequest _$CreateProofRequestFromJson(Map<String, dynamic> json) => _CreateProofRequest(
  claimId: json['claimId'] as String?,
  contentType: json['contentType'] as String?,
  fileName: json['fileName'] as String?,
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
);

Map<String, dynamic> _$CreateProofRequestToJson(_CreateProofRequest instance) => <String, dynamic>{
  'claimId': instance.claimId,
  'contentType': instance.contentType,
  'fileName': instance.fileName,
  'sizeBytes': instance.sizeBytes,
};
