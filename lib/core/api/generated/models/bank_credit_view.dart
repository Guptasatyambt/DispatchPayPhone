// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'bank_credit_account_view.dart';
import 'bank_credit_customer_view.dart';
import 'bank_credit_view_status.dart';
import 'settled_payment_view.dart';

part 'bank_credit_view.freezed.dart';
part 'bank_credit_view.g.dart';

/// A verified bank credit; amounts in paise.
@Freezed()
abstract class BankCreditView with _$BankCreditView {
  const factory BankCreditView({
    int? amount,
    BankCreditAccountView? bankAccount,
    DateTime? createdAt,

    /// while <code>ASSIGNED</code>
    BankCreditCustomerView? customer,
    String? description,
    String? duplicateOfId,
    String? id,
    String? importId,
    String? number,

    /// the payment it settles while <code>ASSIGNED</code> or <code>LINKED</code>
    String? paymentId,

    /// every payment it settled, reversed ones too, oldest first
    List<SettledPaymentView>? payments,
    String? reference,
    String? reviewNote,

    /// why it needed review, if it did
    String? reviewReason,
    DateTime? reviewedAt,
    String? reviewedByMembershipId,
    BankCreditViewStatus? status,
    String? txnDate,
    int? version,
  }) = _BankCreditView;

  factory BankCreditView.fromJson(Map<String, Object?> json) => _$BankCreditViewFromJson(json);
}
