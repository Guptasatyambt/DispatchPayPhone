// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_opening_balance_request.freezed.dart';
part 'customer_opening_balance_request.g.dart';

/// What a new customer already owed (their previous balance), as of a date.
@Freezed()
abstract class CustomerOpeningBalanceRequest with _$CustomerOpeningBalanceRequest {
  const factory CustomerOpeningBalanceRequest({
    /// paise, greater than zero
    required int amount,

    /// ISO date; invoices dated on or before it are covered by this balance
    required String asOfDate,
  }) = _CustomerOpeningBalanceRequest;

  factory CustomerOpeningBalanceRequest.fromJson(Map<String, Object?> json) =>
      _$CustomerOpeningBalanceRequestFromJson(json);
}
