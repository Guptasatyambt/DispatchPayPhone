// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'inspection_line_request.dart';

part 'inspect_request.freezed.dart';
part 'inspect_request.g.dart';

@Freezed()
abstract class InspectRequest with _$InspectRequest {
  const factory InspectRequest({
    required int version,

    /// one of {@link CreditNoteDecision CreditNoteDecision}; unchanged when omitted
    String? creditNoteDecision,
    List<InspectionLineRequest>? lines,
    String? note,
  }) = _InspectRequest;
  
  factory InspectRequest.fromJson(Map<String, Object?> json) => _$InspectRequestFromJson(json);
}
