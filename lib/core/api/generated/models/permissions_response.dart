// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'godown_scope.dart';
import 'permissions_response_permissions.dart';
import 'permissions_response_role.dart';

part 'permissions_response.freezed.dart';
part 'permissions_response.g.dart';

@Freezed()
abstract class PermissionsResponse with _$PermissionsResponse {
  const factory PermissionsResponse({
    String? businessId,
    GodownScope? godownScope,
    String? membershipId,
    List<PermissionsResponsePermissions>? permissions,
    PermissionsResponseRole? role,
  }) = _PermissionsResponse;
  
  factory PermissionsResponse.fromJson(Map<String, Object?> json) => _$PermissionsResponseFromJson(json);
}
