// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'aging_amounts.dart';

part 'aging_customer_row.freezed.dart';
part 'aging_customer_row.g.dart';

@Freezed()
abstract class AgingCustomerRow with _$AgingCustomerRow {
  const factory AgingCustomerRow({AgingAmounts? amounts, String? customerId, String? customerName, int? openInvoices}) =
      _AgingCustomerRow;

  factory AgingCustomerRow.fromJson(Map<String, Object?> json) => _$AgingCustomerRowFromJson(json);
}
