// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'dispatch_customer_ref.dart';
import 'dispatch_summary_status.dart';

part 'dispatch_summary.freezed.dart';
part 'dispatch_summary.g.dart';

@Freezed()
abstract class DispatchSummary with _$DispatchSummary {
  const factory DispatchSummary({
    DateTime? confirmedAt,
    DateTime? createdAt,
    DispatchCustomerRef? customer,
    String? dispatchDate,
    String? godownId,
    String? godownName,
    String? id,
    int? lineCount,
    String? number,
    String? orderId,
    String? orderNumber,
    DispatchSummaryStatus? status,
    int? version,
  }) = _DispatchSummary;
  
  factory DispatchSummary.fromJson(Map<String, Object?> json) => _$DispatchSummaryFromJson(json);
}
