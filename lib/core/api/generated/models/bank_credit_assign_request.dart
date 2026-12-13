// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_request.dart';

part 'bank_credit_assign_request.freezed.dart';
part 'bank_credit_assign_request.g.dart';

@Freezed()
abstract class BankCreditAssignRequest with _$BankCreditAssignRequest {
  const factory BankCreditAssignRequest({
    List<AllocationRequest>? allocations,

    /// a submitted UPI, BANK_TRANSFER or OTHER claim of the customer this credit answers
    String? claimId,
    String? customerId,
  }) = _BankCreditAssignRequest;

  factory BankCreditAssignRequest.fromJson(Map<String, Object?> json) => _$BankCreditAssignRequestFromJson(json);
}
