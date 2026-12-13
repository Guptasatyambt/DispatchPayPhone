// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_detail_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentDetailView _$PaymentDetailViewFromJson(Map<String, dynamic> json) => _PaymentDetailView(
  item: json['item'] == null ? null : PaymentItemView.fromJson(json['item'] as Map<String, dynamic>),
  settlements: (json['settlements'] as List<dynamic>?)
      ?.map((e) => SettlementView.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PaymentDetailViewToJson(_PaymentDetailView instance) => <String, dynamic>{
  'item': instance.item,
  'settlements': instance.settlements,
};
