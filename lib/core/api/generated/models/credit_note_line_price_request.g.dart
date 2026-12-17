// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_note_line_price_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreditNoteLinePriceRequest _$CreditNoteLinePriceRequestFromJson(Map<String, dynamic> json) =>
    _CreditNoteLinePriceRequest(
      creditNoteLineId: json['creditNoteLineId'] as String,
      unitPrice: (json['unitPrice'] as num).toInt(),
    );

Map<String, dynamic> _$CreditNoteLinePriceRequestToJson(_CreditNoteLinePriceRequest instance) => <String, dynamic>{
  'creditNoteLineId': instance.creditNoteLineId,
  'unitPrice': instance.unitPrice,
};
