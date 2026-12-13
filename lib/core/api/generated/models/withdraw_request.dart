// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'withdraw_request.freezed.dart';
part 'withdraw_request.g.dart';

@Freezed()
abstract class WithdrawRequest with _$WithdrawRequest {
  const factory WithdrawRequest({String? note}) = _WithdrawRequest;

  factory WithdrawRequest.fromJson(Map<String, Object?> json) => _$WithdrawRequestFromJson(json);
}
