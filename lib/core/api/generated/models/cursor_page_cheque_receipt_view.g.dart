// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_cheque_receipt_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageChequeReceiptView _$CursorPageChequeReceiptViewFromJson(Map<String, dynamic> json) =>
    _CursorPageChequeReceiptView(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => ChequeReceiptView.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$CursorPageChequeReceiptViewToJson(_CursorPageChequeReceiptView instance) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
