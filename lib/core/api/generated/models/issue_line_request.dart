// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'issue_line_request.freezed.dart';
part 'issue_line_request.g.dart';

/// <code>quantity</code> in <code>unit</code> (the product's base unit when omitted); <code>unitPrice</code> paise.
///  per that unit, the product's price when omitted; percentages 0 to 100 with 2 decimals.
@Freezed()
abstract class IssueLineRequest with _$IssueLineRequest {
  const factory IssueLineRequest({
    required String productId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    required String quantity,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? discountPercent,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? taxRate,
    String? unit,
    int? unitPrice,
  }) = _IssueLineRequest;

  factory IssueLineRequest.fromJson(Map<String, Object?> json) => _$IssueLineRequestFromJson(json);
}
