// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totals.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Totals _$TotalsFromJson(Map<String, dynamic> json) => _Totals(
  amount: (json['amount'] as num?)?.toInt(),
  charges: (json['charges'] as num?)?.toInt(),
  discount: (json['discount'] as num?)?.toInt(),
  tax: (json['tax'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$TotalsToJson(_Totals instance) => <String, dynamic>{
  'amount': instance.amount,
  'charges': instance.charges,
  'discount': instance.discount,
  'tax': instance.tax,
  'total': instance.total,
};
