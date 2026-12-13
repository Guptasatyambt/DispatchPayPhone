// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'proposal_view.dart';
import 'result_view.dart';
import 'voice_command_view_status.dart';

part 'voice_command_view.freezed.dart';
part 'voice_command_view.g.dart';

/// A voice command as its member sees it.
@Freezed()
abstract class VoiceCommandView with _$VoiceCommandView {
  const factory VoiceCommandView({
    /// the live answer of an <code>ANSWERED</code> query
    dynamic answer,

    /// why the answer could not be read (e.g. <code>ACCESS_DENIED</code>)
    String? answerError,
    String? asrVersion,
    DateTime? capturedAt,
    String? clientOperationId,
    DateTime? createdAt,
    List<String>? detectedIntents,

    /// until when it may still be extracted, clarified or confirmed
    DateTime? expiresAt,
    String? failureCode,
    String? failureMessage,
    String? id,
    String? intent,
    String? locale,
    ProposalView? proposal,

    /// what an <code>EXECUTED</code> command created
    ResultView? result,
    VoiceCommandViewStatus? status,

    /// <code>null</code> once purged by retention
    String? transcript,
    String? unsupportedReason,
    DateTime? updatedAt,
  }) = _VoiceCommandView;

  factory VoiceCommandView.fromJson(Map<String, Object?> json) => _$VoiceCommandViewFromJson(json);
}
