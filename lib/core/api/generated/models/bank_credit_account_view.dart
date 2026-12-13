// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'bank_credit_account_view.freezed.dart';
part 'bank_credit_account_view.g.dart';

@Freezed()
abstract class BankCreditAccountView with _$BankCreditAccountView {
  const factory BankCreditAccountView({String? accountLast4, String? id, String? name}) = _BankCreditAccountView;

  factory BankCreditAccountView.fromJson(Map<String, Object?> json) => _$BankCreditAccountViewFromJson(json);
}
