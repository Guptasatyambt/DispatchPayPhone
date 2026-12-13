// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/clarify_request.dart';
import '../models/submit_request.dart';
import '../models/voice_command_view.dart';
import '../models/voice_confirm_request.dart';

part 'm11_voice_commands_client.g.dart';

@RestApi()
abstract class M11VoiceCommandsClient {
  factory M11VoiceCommandsClient(Dio dio, {String? baseUrl}) = _M11VoiceCommandsClient;

  /// Submits a transcript (<code>202</code>); poll <code>GET /v1/voice-commands/{id</code>} for the proposal.
  ///
  /// Submits a transcript (<code>202</code>); poll <code>GET /v1/voice-commands/{id</code>} for the proposal.
  ///  The same <code>clientOperationId</code> returns the existing command; <code>409</code> when it was used for.
  ///  another transcript.
  @POST('/v1/voice-commands')
  Future<VoiceCommandView> voiceCommandSubmit({@Body() required SubmitRequest body});

  /// Returns the command with its current proposal, or the live answer of a query.
  ///
  /// Returns the command with its current proposal, or the live answer of a query.
  @GET('/v1/voice-commands/{id}')
  Future<VoiceCommandView> voiceCommandGet({@Path('id') required String id});

  /// Cancels a command that has not run.
  ///
  /// Cancels a command that has not run. <code>409 INVALID_VOICE_STATE</code> for an executed command:.
  ///  reverse what it created in its own module instead.
  @POST('/v1/voice-commands/{id}/cancel')
  Future<VoiceCommandView> voiceCommandCancel({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Answers open items of the current revision with proposed candidate ids or values, making a new.
  ///  revision.
  ///
  /// Answers open items of the current revision with proposed candidate ids or values, making a new.
  ///  revision. <code>409 VERSION_CONFLICT</code> for a stale revision; <code>422</code> for anything not proposed.
  @POST('/v1/voice-commands/{id}/clarifications')
  Future<VoiceCommandView> voiceCommandClarify({
    @Path('id') required String id,
    @Body() required ClarifyRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Confirms the current revision, running its action once (orders and dispatches as drafts).
  ///
  /// Confirms the current revision, running its action once (orders and dispatches as drafts). A retry.
  ///  returns the stored result. <code>409 VERSION_CONFLICT</code> when the revision or hash is not current;.
  ///  <code>409 INVALID_VOICE_STATE</code> unless ready to confirm.
  @POST('/v1/voice-commands/{id}/confirm')
  Future<VoiceCommandView> voiceCommandConfirm({
    @Path('id') required String id,
    @Body() required VoiceConfirmRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });
}
