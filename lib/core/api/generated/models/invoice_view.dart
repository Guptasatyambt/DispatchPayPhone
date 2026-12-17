// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'credit_ref.dart';
import 'dispatch_link_view.dart';
import 'invoice_charge_view.dart';
import 'invoice_customer_view.dart';
import 'invoice_line_view.dart';
import 'invoice_view_kind.dart';
import 'invoice_view_review_status.dart';
import 'invoice_view_source.dart';
import 'invoice_view_status.dart';

part 'invoice_view.freezed.dart';
part 'invoice_view.g.dart';

/// Amounts in paise. <code>totalAmount = goodsAmount - discountAmount + taxAmount + chargesAmount</code>.
///  (<code>taxAmount</code> is the tax of the lines); <code>outstandingAmount = totalAmount - creditedAmount.
///  - adjustedAmount - allocatedAmount</code>, from approved credits and active allocations of payments.
///  only. While <code>PRICE_PENDING</code> the amounts cover the priced lines only and nothing is.
///  outstanding.
@Freezed()
abstract class InvoiceView with _$InvoiceView {
  const factory InvoiceView({
    int? adjustedAmount,
    int? allocatedAmount,
    List<InvoiceChargeView>? charges,
    int? chargesAmount,
    DateTime? createdAt,
    String? createdByMembershipId,
    int? creditedAmount,
    List<CreditRef>? credits,
    InvoiceCustomerView? customer,
    int? discountAmount,
    List<DispatchLinkView>? dispatches,
    String? dueDate,
    int? goodsAmount,
    String? id,
    String? invoiceDate,
    InvoiceViewKind? kind,

    /// of an invoice DispatchPay issued (<code>source</code> DISPATCH or ISSUED); empty otherwise
    List<InvoiceLineView>? lines,
    String? note,
    String? number,
    int? outstandingAmount,
    bool? overdue,
    String? reviewNote,
    InvoiceViewReviewStatus? reviewStatus,
    InvoiceViewSource? source,
    InvoiceViewStatus? status,
    int? taxAmount,
    int? totalAmount,

    /// lines with a quantity and no price yet
    int? unpricedLines,
    DateTime? updatedAt,
    int? version,
  }) = _InvoiceView;

  factory InvoiceView.fromJson(Map<String, Object?> json) => _$InvoiceViewFromJson(json);
}
