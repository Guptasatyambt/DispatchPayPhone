// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_bank_credit_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageBankCreditView _$CursorPageBankCreditViewFromJson(Map<String, dynamic> json) => _CursorPageBankCreditView(
  items: (json['items'] as List<dynamic>?)?.map((e) => BankCreditView.fromJson(e as Map<String, dynamic>)).toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$CursorPageBankCreditViewToJson(_CursorPageBankCreditView instance) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
