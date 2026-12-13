// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_detail_view.dart';

part 'cursor_page_allocation_detail_view.freezed.dart';
part 'cursor_page_allocation_detail_view.g.dart';

/// A page of a history read with an opaque cursor: pass <code>nextCursor</code> back as <code>?cursor=</code>.
///  for the following page; it is <code>null</code> on the last page. Unlike offset pages, rows added.
///  meanwhile never shift or repeat rows across pages.
@Freezed()
abstract class CursorPageAllocationDetailView with _$CursorPageAllocationDetailView {
  const factory CursorPageAllocationDetailView({List<AllocationDetailView>? items, String? nextCursor}) =
      _CursorPageAllocationDetailView;

  factory CursorPageAllocationDetailView.fromJson(Map<String, Object?> json) =>
      _$CursorPageAllocationDetailViewFromJson(json);
}
