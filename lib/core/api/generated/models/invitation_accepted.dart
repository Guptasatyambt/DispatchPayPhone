// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'invitation_accepted_role.dart';

part 'invitation_accepted.freezed.dart';
part 'invitation_accepted.g.dart';

@Freezed()
abstract class InvitationAccepted with _$InvitationAccepted {
  const factory InvitationAccepted({
    String? businessId,
    String? businessName,
    String? membershipId,
    InvitationAcceptedRole? role,
    String? status,
  }) = _InvitationAccepted;
  
  factory InvitationAccepted.fromJson(Map<String, Object?> json) => _$InvitationAcceptedFromJson(json);
}
