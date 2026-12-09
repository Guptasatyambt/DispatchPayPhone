// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_alias_view.freezed.dart';
part 'customer_alias_view.g.dart';

@Freezed()
abstract class CustomerAliasView with _$CustomerAliasView {
  const factory CustomerAliasView({
    String? alias,
    DateTime? approvedAt,
    String? approvedByMembershipId,
    String? id,
  }) = _CustomerAliasView;
  
  factory CustomerAliasView.fromJson(Map<String, Object?> json) => _$CustomerAliasViewFromJson(json);
}
