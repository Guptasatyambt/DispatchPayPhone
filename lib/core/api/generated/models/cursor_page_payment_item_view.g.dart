// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_payment_item_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPagePaymentItemView _$CursorPagePaymentItemViewFromJson(Map<String, dynamic> json) => _CursorPagePaymentItemView(
  items: (json['items'] as List<dynamic>?)?.map((e) => PaymentItemView.fromJson(e as Map<String, dynamic>)).toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$CursorPagePaymentItemViewToJson(_CursorPagePaymentItemView instance) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
