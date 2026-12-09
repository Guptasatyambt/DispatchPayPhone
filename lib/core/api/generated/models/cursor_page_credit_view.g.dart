// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_credit_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageCreditView _$CursorPageCreditViewFromJson(
  Map<String, dynamic> json,
) => _CursorPageCreditView(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => CreditView.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$CursorPageCreditViewToJson(
  _CursorPageCreditView instance,
) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
