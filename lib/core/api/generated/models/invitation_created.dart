// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invitation_created.freezed.dart';
part 'invitation_created.g.dart';

@Freezed()
abstract class InvitationCreated with _$InvitationCreated {
  const factory InvitationCreated({
    String? businessId,
    String? businessName,
    DateTime? createdAt,
    String? email,
    DateTime? expiresAt,
    String? id,
    String? status,
  }) = _InvitationCreated;
  
  factory InvitationCreated.fromJson(Map<String, Object?> json) => _$InvitationCreatedFromJson(json);
}
