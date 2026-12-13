// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'cash_receipt_reverse_request.freezed.dart';
part 'cash_receipt_reverse_request.g.dart';

@Freezed()
abstract class CashReceiptReverseRequest with _$CashReceiptReverseRequest {
  const factory CashReceiptReverseRequest({String? reason}) = _CashReceiptReverseRequest;

  factory CashReceiptReverseRequest.fromJson(Map<String, Object?> json) => _$CashReceiptReverseRequestFromJson(json);
}
