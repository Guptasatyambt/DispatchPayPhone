// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_cash_receipt_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageCashReceiptView _$CursorPageCashReceiptViewFromJson(Map<String, dynamic> json) => _CursorPageCashReceiptView(
  items: (json['items'] as List<dynamic>?)?.map((e) => CashReceiptView.fromJson(e as Map<String, dynamic>)).toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$CursorPageCashReceiptViewToJson(_CursorPageCashReceiptView instance) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
