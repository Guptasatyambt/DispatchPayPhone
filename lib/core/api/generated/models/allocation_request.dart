// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'allocation_request.freezed.dart';
part 'allocation_request.g.dart';

@Freezed()
abstract class AllocationRequest with _$AllocationRequest {
  const factory AllocationRequest({int? amount, String? invoiceId}) = _AllocationRequest;

  factory AllocationRequest.fromJson(Map<String, Object?> json) => _$AllocationRequestFromJson(json);
}
