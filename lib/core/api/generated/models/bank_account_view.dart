// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'bank_account_view.freezed.dart';
part 'bank_account_view.g.dart';

@Freezed()
abstract class BankAccountView with _$BankAccountView {
  const factory BankAccountView({
    String? accountLast4,
    bool? archived,
    String? bankName,
    DateTime? createdAt,
    String? id,
    String? name,
    int? version,
  }) = _BankAccountView;

  factory BankAccountView.fromJson(Map<String, Object?> json) => _$BankAccountViewFromJson(json);
}
