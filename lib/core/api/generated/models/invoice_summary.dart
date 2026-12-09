// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'invoice_customer_view.dart';
import 'invoice_summary_kind.dart';
import 'invoice_summary_review_status.dart';
import 'invoice_summary_status.dart';

part 'invoice_summary.freezed.dart';
part 'invoice_summary.g.dart';

@Freezed()
abstract class InvoiceSummary with _$InvoiceSummary {
  const factory InvoiceSummary({
    DateTime? createdAt,
    InvoiceCustomerView? customer,
    String? dueDate,
    String? id,
    String? invoiceDate,
    InvoiceSummaryKind? kind,
    String? number,
    int? outstandingAmount,
    bool? overdue,
    InvoiceSummaryReviewStatus? reviewStatus,
    InvoiceSummaryStatus? status,
    int? totalAmount,
  }) = _InvoiceSummary;
  
  factory InvoiceSummary.fromJson(Map<String, Object?> json) => _$InvoiceSummaryFromJson(json);
}
