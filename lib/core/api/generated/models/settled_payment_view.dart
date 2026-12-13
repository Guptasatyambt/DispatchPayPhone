// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'settled_payment_view_kind.dart';
import 'settled_payment_view_status.dart';

part 'settled_payment_view.freezed.dart';
part 'settled_payment_view.g.dart';

/// A payment the credit settled: an assignment, or the cleared cheque it is linked to.
@Freezed()
abstract class SettledPaymentView with _$SettledPaymentView {
  const factory SettledPaymentView({
    int? allocatedAmount,
    String? customerId,
    String? id,
    SettledPaymentViewKind? kind,
    String? number,
    String? receivedOn,
    SettledPaymentViewStatus? status,
  }) = _SettledPaymentView;

  factory SettledPaymentView.fromJson(Map<String, Object?> json) => _$SettledPaymentViewFromJson(json);
}
