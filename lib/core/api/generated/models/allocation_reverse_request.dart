// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'allocation_reverse_request.freezed.dart';
part 'allocation_reverse_request.g.dart';

@Freezed()
abstract class AllocationReverseRequest with _$AllocationReverseRequest {
  const factory AllocationReverseRequest({String? reason}) = _AllocationReverseRequest;

  factory AllocationReverseRequest.fromJson(Map<String, Object?> json) => _$AllocationReverseRequestFromJson(json);
}
