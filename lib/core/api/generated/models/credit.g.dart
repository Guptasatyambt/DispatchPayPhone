// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Credit _$CreditFromJson(Map<String, dynamic> json) => _Credit(
  creditLimit: (json['creditLimit'] as num?)?.toInt(),
  paymentTermsDays: (json['paymentTermsDays'] as num?)?.toInt(),
);

Map<String, dynamic> _$CreditToJson(_Credit instance) => <String, dynamic>{
  'creditLimit': instance.creditLimit,
  'paymentTermsDays': instance.paymentTermsDays,
};
