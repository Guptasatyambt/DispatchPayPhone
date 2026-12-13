// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'bank_credit_duplicate_request.freezed.dart';
part 'bank_credit_duplicate_request.g.dart';

@Freezed()
abstract class BankCreditDuplicateRequest with _$BankCreditDuplicateRequest {
  const factory BankCreditDuplicateRequest({String? duplicateOfId, String? note}) = _BankCreditDuplicateRequest;

  factory BankCreditDuplicateRequest.fromJson(Map<String, Object?> json) => _$BankCreditDuplicateRequestFromJson(json);
}
