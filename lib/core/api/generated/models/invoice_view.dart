// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'credit_ref.dart';
import 'dispatch_link_view.dart';
import 'invoice_charge_view.dart';
import 'invoice_customer_view.dart';
import 'invoice_view_kind.dart';
import 'invoice_view_review_status.dart';
import 'invoice_view_source.dart';
import 'invoice_view_status.dart';

part 'invoice_view.freezed.dart';
part 'invoice_view.g.dart';

/// Amounts in paise. <code>totalAmount = goodsAmount - discountAmount + chargesAmount</code>;.
///  <code>outstandingAmount = totalAmount - creditedAmount - adjustedAmount - allocatedAmount</code>, from.
///  approved credits and active allocations of payments only.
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
    String? note,
    String? number,
    int? outstandingAmount,
    bool? overdue,
    String? reviewNote,
    InvoiceViewReviewStatus? reviewStatus,
    InvoiceViewSource? source,
    InvoiceViewStatus? status,
    int? totalAmount,
    DateTime? updatedAt,
    int? version,
  }) = _InvoiceView;

  factory InvoiceView.fromJson(Map<String, Object?> json) => _$InvoiceViewFromJson(json);
}
