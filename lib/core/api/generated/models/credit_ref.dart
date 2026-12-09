// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'credit_ref_status.dart';

part 'credit_ref.freezed.dart';
part 'credit_ref.g.dart';

/// A credit note or adjustment against the invoice, approved or not.
@Freezed()
abstract class CreditRef with _$CreditRef {
  const factory CreditRef({
    int? amount,
    String? date,
    String? id,
    String? kind,
    String? number,
    CreditRefStatus? status,
    String? type,
  }) = _CreditRef;
  
  factory CreditRef.fromJson(Map<String, Object?> json) => _$CreditRefFromJson(json);
}
