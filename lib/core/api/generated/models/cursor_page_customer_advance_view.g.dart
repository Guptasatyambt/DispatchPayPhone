// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_customer_advance_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageCustomerAdvanceView _$CursorPageCustomerAdvanceViewFromJson(Map<String, dynamic> json) =>
    _CursorPageCustomerAdvanceView(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => CustomerAdvanceView.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$CursorPageCustomerAdvanceViewToJson(_CursorPageCustomerAdvanceView instance) =>
    <String, dynamic>{'items': instance.items, 'nextCursor': instance.nextCursor};
