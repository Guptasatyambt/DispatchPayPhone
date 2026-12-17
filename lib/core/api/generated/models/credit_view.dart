// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'credit_customer_view.dart';
import 'credit_line_view.dart';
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

    /// the returned goods of a <code>RETURN</code> credit note; empty otherwise
    List<CreditLineView>? lines,
    String? note,
    String? number,
    String? returnId,

    /// <code>MANUAL</code>, or <code>RETURN</code> for a credit note built from an inspected return
    String? source,
    CreditViewStatus? status,
    String? type,
    int? version,
  }) = _CreditView;

  factory CreditView.fromJson(Map<String, Object?> json) => _$CreditViewFromJson(json);
}
