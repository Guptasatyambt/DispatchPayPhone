// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'revoke_request_scope.dart';

part 'revoke_request.freezed.dart';
part 'revoke_request.g.dart';

@Freezed()
abstract class RevokeRequest with _$RevokeRequest {
  const factory RevokeRequest({
    required RevokeRequestScope scope,
    String? sessionId,
    bool? sessionIdMatchingScope,
  }) = _RevokeRequest;
  
  factory RevokeRequest.fromJson(Map<String, Object?> json) => _$RevokeRequestFromJson(json);
}
