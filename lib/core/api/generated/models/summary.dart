// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'summary.freezed.dart';
part 'summary.g.dart';

@Freezed()
abstract class Summary with _$Summary {
  const factory Summary({
    String? asOf,
    int? customersOwing,

    /// invoices with something outstanding
    int? openInvoices,

    /// outstanding on invoices due before <code>asOf</code>
    int? overdueAmount,
    int? overdueInvoices,
    int? totalOutstanding,
  }) = _Summary;

  factory Summary.fromJson(Map<String, Object?> json) => _$SummaryFromJson(json);
}
