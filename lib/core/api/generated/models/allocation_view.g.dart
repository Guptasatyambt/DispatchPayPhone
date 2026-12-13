// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocation_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllocationView _$AllocationViewFromJson(Map<String, dynamic> json) => _AllocationView(
  allocatedOn: json['allocatedOn'] as String?,
  amount: (json['amount'] as num?)?.toInt(),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  id: json['id'] as String?,
  invoiceId: json['invoiceId'] as String?,
  invoiceNumber: json['invoiceNumber'] as String?,
  reversedAt: json['reversedAt'] == null ? null : DateTime.parse(json['reversedAt'] as String),
  status: json['status'] as String?,
);

Map<String, dynamic> _$AllocationViewToJson(_AllocationView instance) => <String, dynamic>{
  'allocatedOn': instance.allocatedOn,
  'amount': instance.amount,
  'createdAt': instance.createdAt?.toIso8601String(),
  'id': instance.id,
  'invoiceId': instance.invoiceId,
  'invoiceNumber': instance.invoiceNumber,
  'reversedAt': instance.reversedAt?.toIso8601String(),
  'status': instance.status,
};
