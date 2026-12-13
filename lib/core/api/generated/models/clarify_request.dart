// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'clarification_answer.dart';

part 'clarify_request.freezed.dart';
part 'clarify_request.g.dart';

@Freezed()
abstract class ClarifyRequest with _$ClarifyRequest {
  const factory ClarifyRequest({
    List<ClarificationAnswer>? answers,

    /// the revision the answers are for: the current one
    int? revision,
  }) = _ClarifyRequest;

  factory ClarifyRequest.fromJson(Map<String, Object?> json) => _$ClarifyRequestFromJson(json);
}
