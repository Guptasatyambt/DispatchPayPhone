// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'open_item.dart';
import 'slot.dart';

part 'proposal_view.freezed.dart';
part 'proposal_view.g.dart';

/// The current proposal.
@Freezed()
abstract class ProposalView with _$ProposalView {
  const factory ProposalView({
    DateTime? createdAt,

    /// echo it with <code>revision</code> to confirm
    String? hash,
    String? intent,
    String? modelVersion,
    List<OpenItem>? openItems,
    String? promptVersion,
    String? provider,

    /// no open items left (for a query: answered)
    bool? readyToConfirm,
    int? revision,
    Map<String, Slot>? slots,
  }) = _ProposalView;

  factory ProposalView.fromJson(Map<String, Object?> json) => _$ProposalViewFromJson(json);
}
