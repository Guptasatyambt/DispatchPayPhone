// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_note_reprice_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreditNoteRepriceRequest _$CreditNoteRepriceRequestFromJson(Map<String, dynamic> json) => _CreditNoteRepriceRequest(
  version: (json['version'] as num).toInt(),
  lines: (json['lines'] as List<dynamic>?)
      ?.map((e) => CreditNoteLinePriceRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CreditNoteRepriceRequestToJson(_CreditNoteRepriceRequest instance) => <String, dynamic>{
  'version': instance.version,
  'lines': instance.lines,
};
