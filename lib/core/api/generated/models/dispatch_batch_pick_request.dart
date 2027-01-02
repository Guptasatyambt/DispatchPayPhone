// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dispatch_batch_pick_request.freezed.dart';
part 'dispatch_batch_pick_request.g.dart';

@Freezed()
abstract class DispatchBatchPickRequest with _$DispatchBatchPickRequest {
  const factory DispatchBatchPickRequest({
    String? batchNumber,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
  }) = _DispatchBatchPickRequest;

  factory DispatchBatchPickRequest.fromJson(Map<String, Object?> json) => _$DispatchBatchPickRequestFromJson(json);
}
