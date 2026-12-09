// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_invitation_request.freezed.dart';
part 'create_invitation_request.g.dart';

@Freezed()
abstract class CreateInvitationRequest with _$CreateInvitationRequest {
  const factory CreateInvitationRequest({
    required String email,
  }) = _CreateInvitationRequest;
  
  factory CreateInvitationRequest.fromJson(Map<String, Object?> json) => _$CreateInvitationRequestFromJson(json);
}
