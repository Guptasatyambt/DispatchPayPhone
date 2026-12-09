// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'order_customer_ref.dart';
import 'order_summary_status.dart';

part 'order_summary.freezed.dart';
part 'order_summary.g.dart';

@Freezed()
abstract class OrderSummary with _$OrderSummary {
  const factory OrderSummary({
    DateTime? createdAt,
    OrderCustomerRef? customer,
    String? godownId,
    String? godownName,
    String? id,
    int? lineCount,
    String? number,
    String? promisedDate,
    String? requestedDate,
    OrderSummaryStatus? status,

    /// paise; <code>null</code> while a draft line has no price
    int? total,
    DateTime? updatedAt,
    int? version,
  }) = _OrderSummary;
  
  factory OrderSummary.fromJson(Map<String, Object?> json) => _$OrderSummaryFromJson(json);
}
