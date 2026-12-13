// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'allocation_view.freezed.dart';
part 'allocation_view.g.dart';

@Freezed()
abstract class AllocationView with _$AllocationView {
  const factory AllocationView({
    String? allocatedOn,
    int? amount,
    DateTime? createdAt,
    String? id,
    String? invoiceId,

    /// <code>null</code> for an opening balance
    String? invoiceNumber,
    DateTime? reversedAt,
    String? status,
  }) = _AllocationView;

  factory AllocationView.fromJson(Map<String, Object?> json) => _$AllocationViewFromJson(json);
}
