// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_request.freezed.dart';
part 'submit_request.g.dart';

@Freezed()
abstract class SubmitRequest with _$SubmitRequest {
  const factory SubmitRequest({
    String? asrVersion,

    /// when the member spoke, ISO-8601 with offset; the server's time when omitted.
    ///                           or more than 10 minutes off.
    String? capturedAt,

    /// the client's id for this submission; resubmitting it returns the same command
    String? clientOperationId,

    /// e.g. <code>hi-IN</code>, <code>en-IN</code>
    String? locale,

    /// the (edited) ASR text
    String? transcript,
  }) = _SubmitRequest;

  factory SubmitRequest.fromJson(Map<String, Object?> json) => _$SubmitRequestFromJson(json);
}
