// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'grants_request.freezed.dart';
part 'grants_request.g.dart';

@Freezed()
abstract class GrantsRequest with _$GrantsRequest {
  const factory GrantsRequest({
    /// the complete set of grants after the change; must come from the catalog
    required List<String> permissions,

    /// the worker's authorization version as last read
    required int version,
  }) = _GrantsRequest;
  
  factory GrantsRequest.fromJson(Map<String, Object?> json) => _$GrantsRequestFromJson(json);
}
