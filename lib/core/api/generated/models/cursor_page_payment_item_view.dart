// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_item_view.dart';

part 'cursor_page_payment_item_view.freezed.dart';
part 'cursor_page_payment_item_view.g.dart';

/// A page of a history read with an opaque cursor: pass <code>nextCursor</code> back as <code>?cursor=</code>.
///  for the following page; it is <code>null</code> on the last page. Unlike offset pages, rows added.
///  meanwhile never shift or repeat rows across pages.
@Freezed()
abstract class CursorPagePaymentItemView with _$CursorPagePaymentItemView {
  const factory CursorPagePaymentItemView({List<PaymentItemView>? items, String? nextCursor}) =
      _CursorPagePaymentItemView;

  factory CursorPagePaymentItemView.fromJson(Map<String, Object?> json) => _$CursorPagePaymentItemViewFromJson(json);
}
