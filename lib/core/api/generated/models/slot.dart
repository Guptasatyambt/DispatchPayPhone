// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'slot.freezed.dart';
part 'slot.g.dart';

@Freezed()
abstract class Slot with _$Slot {
  const factory Slot({
    /// how the value reads to the member (a name, "kal → 2026-12-12", "₹5,000.00")
    String? label,
    String? value,
  }) = _Slot;

  factory Slot.fromJson(Map<String, Object?> json) => _$SlotFromJson(json);
}
