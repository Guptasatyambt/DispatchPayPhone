// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'row_error.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RowError _$RowErrorFromJson(Map<String, dynamic> json) => _RowError(
  code: json['code'] as String?,
  column: json['column'] as String?,
  message: json['message'] as String?,
);

Map<String, dynamic> _$RowErrorToJson(_RowError instance) => <String, dynamic>{
  'code': instance.code,
  'column': instance.column,
  'message': instance.message,
};
