// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_expiry_warning.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DispatchExpiryWarning _$DispatchExpiryWarningFromJson(Map<String, dynamic> json) => _DispatchExpiryWarning(
  batchId: json['batchId'] as String?,
  batchNumber: json['batchNumber'] as String?,
  code: json['code'] as String?,
  daysToExpiry: (json['daysToExpiry'] as num?)?.toInt(),
  expiryDate: json['expiryDate'] as String?,
  line: (json['line'] as num?)?.toInt(),
  message: json['message'] as String?,
);

Map<String, dynamic> _$DispatchExpiryWarningToJson(_DispatchExpiryWarning instance) => <String, dynamic>{
  'batchId': instance.batchId,
  'batchNumber': instance.batchNumber,
  'code': instance.code,
  'daysToExpiry': instance.daysToExpiry,
  'expiryDate': instance.expiryDate,
  'line': instance.line,
  'message': instance.message,
};
