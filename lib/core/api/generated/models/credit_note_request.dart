// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit_note_request.freezed.dart';
part 'credit_note_request.g.dart';

@Freezed()
abstract class CreditNoteRequest with _$CreditNoteRequest {
  const factory CreditNoteRequest({
    int? amount,
    String? customerId,

    /// today when omitted
    String? date,

    /// omitted: on account
    String? invoiceId,
    String? note,

    /// one of {@link CreditNoteReason CreditNoteReason}; <code>OTHER</code> needs a note
    String? reason,
    String? returnId,
  }) = _CreditNoteRequest;
  
  factory CreditNoteRequest.fromJson(Map<String, Object?> json) => _$CreditNoteRequestFromJson(json);
}
