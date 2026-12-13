// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'customer_advance_view.dart';

part 'cursor_page_customer_advance_view.freezed.dart';
part 'cursor_page_customer_advance_view.g.dart';

/// A page of a history read with an opaque cursor: pass <code>nextCursor</code> back as <code>?cursor=</code>.
///  for the following page; it is <code>null</code> on the last page. Unlike offset pages, rows added.
///  meanwhile never shift or repeat rows across pages.
@Freezed()
abstract class CursorPageCustomerAdvanceView with _$CursorPageCustomerAdvanceView {
  const factory CursorPageCustomerAdvanceView({List<CustomerAdvanceView>? items, String? nextCursor}) =
      _CursorPageCustomerAdvanceView;

  factory CursorPageCustomerAdvanceView.fromJson(Map<String, Object?> json) =>
      _$CursorPageCustomerAdvanceViewFromJson(json);
}
