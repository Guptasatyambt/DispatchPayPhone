// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dispatch_expiry_warning.freezed.dart';
part 'dispatch_expiry_warning.g.dart';

/// A batch that expired, or expires within the business's near-expiry window, relative to the date.
///  goods leave: today for a draft, the dispatch date once confirmed.
@Freezed()
abstract class DispatchExpiryWarning with _$DispatchExpiryWarning {
  const factory DispatchExpiryWarning({
    String? batchId,
    String? batchNumber,
    String? code,

    /// negative once expired
    int? daysToExpiry,
    String? expiryDate,

    /// the dispatch line number
    int? line,
    String? message,
  }) = _DispatchExpiryWarning;

  factory DispatchExpiryWarning.fromJson(Map<String, Object?> json) => _$DispatchExpiryWarningFromJson(json);
}
