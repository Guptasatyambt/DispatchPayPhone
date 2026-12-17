// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'unmatched_bank_credit_row.dart';
import 'unmatched_claim_row.dart';
import 'unmatched_payment_row.dart';

part 'unmatched.freezed.dart';
part 'unmatched.g.dart';

/// Money not yet matched to invoices. Payments are as of the date (received and not reversed by.
///  then, less what was allocated by then); bank credits and claims are those dated by then that.
///  are still unassigned or unanswered now.
@Freezed()
abstract class Unmatched with _$Unmatched {
  const factory Unmatched({
    String? asOf,
    List<UnmatchedClaimRow>? openClaims,
    int? openClaimsTotal,
    List<UnmatchedPaymentRow>? unappliedPayments,
    int? unappliedTotal,
    List<UnmatchedBankCreditRow>? unassignedBankCredits,
    int? unassignedTotal,
  }) = _Unmatched;

  factory Unmatched.fromJson(Map<String, Object?> json) => _$UnmatchedFromJson(json);
}
