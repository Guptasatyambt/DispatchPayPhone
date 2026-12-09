// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'godowns_request.freezed.dart';
part 'godowns_request.g.dart';

@Freezed()
abstract class GodownsRequest with _$GodownsRequest {
  const factory GodownsRequest({
    /// the complete set of godowns after the change; each must belong to this business
    required List<String> godownIds,

    /// the worker's authorization version as last read
    required int version,
  }) = _GodownsRequest;
  
  factory GodownsRequest.fromJson(Map<String, Object?> json) => _$GodownsRequestFromJson(json);
}
