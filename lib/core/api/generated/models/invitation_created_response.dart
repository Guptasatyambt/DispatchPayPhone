// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invitation_created_response.freezed.dart';
part 'invitation_created_response.g.dart';

/// The created invitation plus its invite link. The link is rebuilt from the id on every response,.
///  replays included, so it is never kept in the idempotency record.
@Freezed()
abstract class InvitationCreatedResponse with _$InvitationCreatedResponse {
  const factory InvitationCreatedResponse({
    String? businessId,
    String? businessName,
    DateTime? createdAt,
    String? email,
    DateTime? expiresAt,
    String? id,
    String? inviteLink,
    String? status,
  }) = _InvitationCreatedResponse;
  
  factory InvitationCreatedResponse.fromJson(Map<String, Object?> json) => _$InvitationCreatedResponseFromJson(json);
}
