// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnRef _$ReturnRefFromJson(Map<String, dynamic> json) => _ReturnRef(
  id: json['id'] as String?,
  number: json['number'] as String?,
  receivedAt: json['receivedAt'] == null
      ? null
      : DateTime.parse(json['receivedAt'] as String),
  status: json['status'] == null
      ? null
      : ReturnRefStatus.fromJson(json['status'] as String),
);

Map<String, dynamic> _$ReturnRefToJson(_ReturnRef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'receivedAt': instance.receivedAt?.toIso8601String(),
      'status': instance.status,
    };
