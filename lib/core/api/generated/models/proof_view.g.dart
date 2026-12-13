// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'proof_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProofView _$ProofViewFromJson(Map<String, dynamic> json) => _ProofView(
  claimId: json['claimId'] as String?,
  completedAt: json['completedAt'] == null ? null : DateTime.parse(json['completedAt'] as String),
  contentType: json['contentType'] as String?,
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  fileName: json['fileName'] as String?,
  id: json['id'] as String?,
  rejectionReason: json['rejectionReason'] as String?,
  sha256: json['sha256'] as String?,
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
  status: json['status'] == null ? null : ProofViewStatus.fromJson(json['status'] as String),
  upload: json['upload'] == null ? null : PaymentProofUpload.fromJson(json['upload'] as Map<String, dynamic>),
  uploadedByMembershipId: json['uploadedByMembershipId'] as String?,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$ProofViewToJson(_ProofView instance) => <String, dynamic>{
  'claimId': instance.claimId,
  'completedAt': instance.completedAt?.toIso8601String(),
  'contentType': instance.contentType,
  'createdAt': instance.createdAt?.toIso8601String(),
  'fileName': instance.fileName,
  'id': instance.id,
  'rejectionReason': instance.rejectionReason,
  'sha256': instance.sha256,
  'sizeBytes': instance.sizeBytes,
  'status': instance.status,
  'upload': instance.upload,
  'uploadedByMembershipId': instance.uploadedByMembershipId,
  'version': instance.version,
};
