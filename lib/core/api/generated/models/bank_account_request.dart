// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'bank_account_request.freezed.dart';
part 'bank_account_request.g.dart';

@Freezed()
abstract class BankAccountRequest with _$BankAccountRequest {
  const factory BankAccountRequest({
    /// the last 4 digits of the account number; the full number is never stored
    String? accountLast4,
    String? bankName,
    String? name,
  }) = _BankAccountRequest;

  factory BankAccountRequest.fromJson(Map<String, Object?> json) => _$BankAccountRequestFromJson(json);
}
