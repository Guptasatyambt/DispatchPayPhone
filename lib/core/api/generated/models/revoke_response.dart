// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'revoke_response.freezed.dart';
part 'revoke_response.g.dart';

@Freezed()
abstract class RevokeResponse with _$RevokeResponse {
  const factory RevokeResponse({
    List<String>? revokedSessionIds,
  }) = _RevokeResponse;
  
  factory RevokeResponse.fromJson(Map<String, Object?> json) => _$RevokeResponseFromJson(json);
}
