// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'credit.dart';
import 'customer_alias_view.dart';
import 'opening_balance.dart';

part 'customer_detail.freezed.dart';
part 'customer_detail.g.dart';

@Freezed()
abstract class CustomerDetail with _$CustomerDetail {
  const factory CustomerDetail({
    String? address,
    List<CustomerAliasView>? aliases,
    String? contactPerson,
    DateTime? createdAt,
    String? createdByMembershipId,

    /// <code>null</code> unless the caller holds {@link Permission#CUSTOMER_RECEIVABLES_READ Permission#CUSTOMER_RECEIVABLES_READ}
    Credit? credit,
    String? id,
    String? name,

    /// what the customer owed when added; <code>null</code> without one or without that.
    ///                        permission.
    OpeningBalance? openingBalance,
    String? phone,
    DateTime? updatedAt,
    String? updatedByMembershipId,
    String? username,
    int? version,
  }) = _CustomerDetail;
  
  factory CustomerDetail.fromJson(Map<String, Object?> json) => _$CustomerDetailFromJson(json);
}
