// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'voice_confirm_request.freezed.dart';
part 'voice_confirm_request.g.dart';

@Freezed()
abstract class VoiceConfirmRequest with _$VoiceConfirmRequest {
  const factory VoiceConfirmRequest({
    /// the current revision's <code>proposal.hash</code>
    String? hash,
    int? revision,
  }) = _VoiceConfirmRequest;

  factory VoiceConfirmRequest.fromJson(Map<String, Object?> json) => _$VoiceConfirmRequestFromJson(json);
}
