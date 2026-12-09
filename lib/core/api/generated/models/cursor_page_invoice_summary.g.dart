// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_invoice_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageInvoiceSummary _$CursorPageInvoiceSummaryFromJson(
  Map<String, dynamic> json,
) => _CursorPageInvoiceSummary(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => InvoiceSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$CursorPageInvoiceSummaryToJson(
  _CursorPageInvoiceSummary instance,
) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
