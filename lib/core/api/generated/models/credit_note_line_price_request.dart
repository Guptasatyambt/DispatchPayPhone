// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit_note_line_price_request.freezed.dart';
part 'credit_note_line_price_request.g.dart';

@Freezed()
abstract class CreditNoteLinePriceRequest with _$CreditNoteLinePriceRequest {
  const factory CreditNoteLinePriceRequest({
    required String creditNoteLineId,

    /// paise per the line's price unit
    required int unitPrice,
  }) = _CreditNoteLinePriceRequest;

  factory CreditNoteLinePriceRequest.fromJson(Map<String, Object?> json) => _$CreditNoteLinePriceRequestFromJson(json);
}
