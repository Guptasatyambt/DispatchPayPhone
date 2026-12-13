// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_claim_view.dart';

part 'cursor_page_payment_claim_view.freezed.dart';
part 'cursor_page_payment_claim_view.g.dart';

/// A page of a history read with an opaque cursor: pass <code>nextCursor</code> back as <code>?cursor=</code>.
///  for the following page; it is <code>null</code> on the last page. Unlike offset pages, rows added.
///  meanwhile never shift or repeat rows across pages.
@Freezed()
abstract class CursorPagePaymentClaimView with _$CursorPagePaymentClaimView {
  const factory CursorPagePaymentClaimView({List<PaymentClaimView>? items, String? nextCursor}) =
      _CursorPagePaymentClaimView;

  factory CursorPagePaymentClaimView.fromJson(Map<String, Object?> json) => _$CursorPagePaymentClaimViewFromJson(json);
}
