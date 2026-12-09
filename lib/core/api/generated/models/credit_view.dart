// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'credit_customer_view.dart';
import 'credit_view_kind.dart';
import 'credit_view_status.dart';

part 'credit_view.freezed.dart';
part 'credit_view.g.dart';

/// A credit note (<code>type</code> is its reason) or an adjustment (<code>type</code> is its type).
@Freezed()
abstract class CreditView with _$CreditView {
  const factory CreditView({
    int? amount,
    DateTime? createdAt,
    String? createdByMembershipId,
    CreditCustomerView? customer,
    String? date,
    DateTime? decidedAt,
    String? decidedByMembershipId,
    String? decisionNote,
    String? id,

    /// <code>null</code> for a credit note on account
    String? invoiceId,
    String? invoiceNumber,
    CreditViewKind? kind,
    String? note,
    String? number,
    String? returnId,
    CreditViewStatus? status,
    String? type,
    int? version,
  }) = _CreditView;
  
  factory CreditView.fromJson(Map<String, Object?> json) => _$CreditViewFromJson(json);
}
