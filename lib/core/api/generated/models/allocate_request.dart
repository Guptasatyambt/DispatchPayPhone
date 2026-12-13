// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_request.dart';

part 'allocate_request.freezed.dart';
part 'allocate_request.g.dart';

@Freezed()
abstract class AllocateRequest with _$AllocateRequest {
  const factory AllocateRequest({
    /// the business date, like 2026-12-01; today when omitted
    String? allocatedOn,

    /// each invoice once, with the paise applied to it
    List<AllocationRequest>? allocations,
    String? note,
  }) = _AllocateRequest;

  factory AllocateRequest.fromJson(Map<String, Object?> json) => _$AllocateRequestFromJson(json);
}
