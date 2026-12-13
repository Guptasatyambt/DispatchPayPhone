// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'cheque_return_view.freezed.dart';
part 'cheque_return_view.g.dart';

@Freezed()
abstract class ChequeReturnView with _$ChequeReturnView {
  const factory ChequeReturnView({
    /// the reversed payment when the cheque had cleared, else <code>null</code>
    String? paymentId,
    int? presentation,
    String? reason,
    DateTime? returnedAt,
    String? returnedByMembershipId,
    String? returnedOn,
  }) = _ChequeReturnView;

  factory ChequeReturnView.fromJson(Map<String, Object?> json) => _$ChequeReturnViewFromJson(json);
}
