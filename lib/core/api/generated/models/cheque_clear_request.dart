// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_request.dart';

part 'cheque_clear_request.freezed.dart';
part 'cheque_clear_request.g.dart';

@Freezed()
abstract class ChequeClearRequest with _$ChequeClearRequest {
  const factory ChequeClearRequest({
    /// parts of the cheque applied to the customer's open invoices; needs.
    ///                       <code>ALLOCATION_MANAGE</code>.
    List<AllocationRequest>? allocations,

    /// the bank's reference for the credit; one reference clears one cheque
    String? bankReference,

    /// the date the bank credited it; today when omitted, never before the cheque date
    String? clearedOn,
  }) = _ChequeClearRequest;

  factory ChequeClearRequest.fromJson(Map<String, Object?> json) => _$ChequeClearRequestFromJson(json);
}
