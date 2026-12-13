// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'proof_download.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProofDownload _$ProofDownloadFromJson(Map<String, dynamic> json) => _ProofDownload(
  expiresAt: json['expiresAt'] == null ? null : DateTime.parse(json['expiresAt'] as String),
  fileName: json['fileName'] as String?,
  url: json['url'] as String?,
);

Map<String, dynamic> _$ProofDownloadToJson(_ProofDownload instance) => <String, dynamic>{
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'fileName': instance.fileName,
  'url': instance.url,
};
