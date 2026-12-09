// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'accept_invitation_request.freezed.dart';
part 'accept_invitation_request.g.dart';

/// <code>token</code> is the invite link from the email or just its token.
@Freezed()
abstract class AcceptInvitationRequest with _$AcceptInvitationRequest {
  const factory AcceptInvitationRequest({
    required String token,
  }) = _AcceptInvitationRequest;
  
  factory AcceptInvitationRequest.fromJson(Map<String, Object?> json) => _$AcceptInvitationRequestFromJson(json);
}
