// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_warning.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockWarning _$StockWarningFromJson(Map<String, dynamic> json) => _StockWarning(
  code: json['code'] as String?,
  line: (json['line'] as num?)?.toInt(),
  message: json['message'] as String?,
);

Map<String, dynamic> _$StockWarningToJson(_StockWarning instance) => <String, dynamic>{
  'code': instance.code,
  'line': instance.line,
  'message': instance.message,
};
