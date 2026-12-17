// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'return_line_request.dart';

part 'record_return_request.freezed.dart';
part 'record_return_request.g.dart';

@Freezed()
abstract class RecordReturnRequest with _$RecordReturnRequest {
  const factory RecordReturnRequest({
    required String dispatchId,

    /// one of {@link CreditNoteDecision CreditNoteDecision}; <code>PENDING</code> when omitted
    String? creditNoteDecision,
    String? id,
    List<ReturnLineRequest>? lines,
    String? note,
  }) = _RecordReturnRequest;

  factory RecordReturnRequest.fromJson(Map<String, Object?> json) => _$RecordReturnRequestFromJson(json);
}
