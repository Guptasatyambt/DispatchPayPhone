// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BatchRef _$BatchRefFromJson(Map<String, dynamic> json) => _BatchRef(
  batchNumber: json['batchNumber'] as String?,
  expiryDate: json['expiryDate'] as String?,
  id: json['id'] as String?,
  manufactureDate: json['manufactureDate'] as String?,
);

Map<String, dynamic> _$BatchRefToJson(_BatchRef instance) => <String, dynamic>{
  'batchNumber': instance.batchNumber,
  'expiryDate': instance.expiryDate,
  'id': instance.id,
  'manufactureDate': instance.manufactureDate,
};
