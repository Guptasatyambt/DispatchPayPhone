// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'credit_note_line_price_request.dart';

part 'credit_note_reprice_request.freezed.dart';
part 'credit_note_reprice_request.g.dart';

@Freezed()
abstract class CreditNoteRepriceRequest with _$CreditNoteRepriceRequest {
  const factory CreditNoteRepriceRequest({required int version, List<CreditNoteLinePriceRequest>? lines}) =
      _CreditNoteRepriceRequest;

  factory CreditNoteRepriceRequest.fromJson(Map<String, Object?> json) => _$CreditNoteRepriceRequestFromJson(json);
}
