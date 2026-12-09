// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_summary.freezed.dart';
part 'customer_summary.g.dart';

@Freezed()
abstract class CustomerSummary with _$CustomerSummary {
  const factory CustomerSummary({
    String? contactPerson,
    String? id,
    List<String>? matchedAliases,
    String? name,
    String? phone,
    String? username,
  }) = _CustomerSummary;
  
  factory CustomerSummary.fromJson(Map<String, Object?> json) => _$CustomerSummaryFromJson(json);
}
