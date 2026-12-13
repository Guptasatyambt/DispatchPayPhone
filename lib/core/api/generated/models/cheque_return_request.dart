// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'cheque_return_request.freezed.dart';
part 'cheque_return_request.g.dart';

@Freezed()
abstract class ChequeReturnRequest with _$ChequeReturnRequest {
  const factory ChequeReturnRequest({
    String? reason,

    /// the date the bank returned it; today when omitted
    String? returnedOn,
  }) = _ChequeReturnRequest;

  factory ChequeReturnRequest.fromJson(Map<String, Object?> json) => _$ChequeReturnRequestFromJson(json);
}
