// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_dispatch_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderDispatchRef _$OrderDispatchRefFromJson(Map<String, dynamic> json) =>
    _OrderDispatchRef(
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      id: json['id'] as String?,
      number: json['number'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$OrderDispatchRefToJson(_OrderDispatchRef instance) =>
    <String, dynamic>{
      'createdAt': instance.createdAt?.toIso8601String(),
      'id': instance.id,
      'number': instance.number,
      'status': instance.status,
    };
