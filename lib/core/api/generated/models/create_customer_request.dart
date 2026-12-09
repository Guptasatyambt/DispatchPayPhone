// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'customer_opening_balance_request.dart';

part 'create_customer_request.freezed.dart';
part 'create_customer_request.g.dart';

@Freezed()
abstract class CreateCustomerRequest with _$CreateCustomerRequest {
  const factory CreateCustomerRequest({
    required String name,

    /// unique within the business, ignoring case; stored lower-case
    required String username,
    String? address,
    String? contactPerson,

    /// in paise
    int? creditLimit,

    /// the customer's previous balance, if any; needs <code>INVOICE_MANAGE</code>
    CustomerOpeningBalanceRequest? openingBalance,

    /// days allowed for payment, 0 for cash
    int? paymentTermsDays,
    String? phone,
  }) = _CreateCustomerRequest;
  
  factory CreateCustomerRequest.fromJson(Map<String, Object?> json) => _$CreateCustomerRequestFromJson(json);
}
