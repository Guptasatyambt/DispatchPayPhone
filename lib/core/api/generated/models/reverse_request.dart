// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'reverse_line_request.dart';

part 'reverse_request.freezed.dart';
part 'reverse_request.g.dart';

@Freezed()
abstract class ReverseRequest with _$ReverseRequest {
  const factory ReverseRequest({
    /// quantities to reverse; everything not yet reversed or returned when omitted
    List<ReverseLineRequest>? lines,
    String? note,

    /// one of {@link ReversalReason ReversalReason}; <code>OTHER</code> needs a note
    String? reason,
  }) = _ReverseRequest;
  
  factory ReverseRequest.fromJson(Map<String, Object?> json) => _$ReverseRequestFromJson(json);
}
