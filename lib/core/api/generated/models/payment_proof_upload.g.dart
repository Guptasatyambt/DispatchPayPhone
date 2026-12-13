// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_proof_upload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentProofUpload _$PaymentProofUploadFromJson(Map<String, dynamic> json) => _PaymentProofUpload(
  expiresAt: json['expiresAt'] == null ? null : DateTime.parse(json['expiresAt'] as String),
  headers: (json['headers'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)),
  method: json['method'] as String?,
  url: json['url'] as String?,
);

Map<String, dynamic> _$PaymentProofUploadToJson(_PaymentProofUpload instance) => <String, dynamic>{
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'headers': instance.headers,
  'method': instance.method,
  'url': instance.url,
};
