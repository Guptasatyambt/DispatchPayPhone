// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_payment_claim_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPagePaymentClaimView _$CursorPagePaymentClaimViewFromJson(Map<String, dynamic> json) =>
    _CursorPagePaymentClaimView(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => PaymentClaimView.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$CursorPagePaymentClaimViewToJson(_CursorPagePaymentClaimView instance) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
