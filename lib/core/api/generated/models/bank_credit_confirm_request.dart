// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'bank_credit_confirm_request.freezed.dart';
part 'bank_credit_confirm_request.g.dart';

@Freezed()
abstract class BankCreditConfirmRequest with _$BankCreditConfirmRequest {
  const factory BankCreditConfirmRequest({String? note}) = _BankCreditConfirmRequest;

  factory BankCreditConfirmRequest.fromJson(Map<String, Object?> json) => _$BankCreditConfirmRequestFromJson(json);
}
