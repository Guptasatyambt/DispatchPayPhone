// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'candidate.dart';

part 'open_item.freezed.dart';
part 'open_item.g.dart';

/// Something the member must settle before confirming.
@Freezed()
abstract class OpenItem with _$OpenItem {
  const factory OpenItem({
    List<Candidate>? candidates,
    String? field,

    /// raised by Spring's checks of the slots (recomputed on every revision), not by.
    ///                    the extraction.
    bool? fromCheck,

    /// <code>PICK</code>: choose one of <code>candidates</code>; <code>VALUE</code>: say or type a value;.
    ///                    <code>RESTATE</code>: cannot be fixed here, cancel and speak again or enter manually.
    String? kind,

    /// the words heard, if any
    String? mention,

    /// why it is open, e.g. <code>MULTIPLE_MATCHES</code>, <code>NOT_FOUND</code>, <code>MISSING</code>,.
    ///                    <code>CONFIRM_UNIT</code>, or the extraction's ambiguity reason.
    String? reason,

    /// a candidate id offered first (e.g. the product's base unit)
    String? suggested,
  }) = _OpenItem;

  factory OpenItem.fromJson(Map<String, Object?> json) => _$OpenItemFromJson(json);
}
