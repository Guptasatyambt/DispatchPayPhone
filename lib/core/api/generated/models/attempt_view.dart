// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'attempt_view.freezed.dart';
part 'attempt_view.g.dart';

@Freezed()
abstract class AttemptView with _$AttemptView {
  const factory AttemptView({
    int? attempt,
    DateTime? attemptedAt,
    String? error,
    String? outcome,
    String? providerMessageId,
    String? providerStatus,
  }) = _AttemptView;

  factory AttemptView.fromJson(Map<String, Object?> json) => _$AttemptViewFromJson(json);
}
