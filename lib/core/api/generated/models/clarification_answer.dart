// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'clarification_answer.freezed.dart';
part 'clarification_answer.g.dart';

@Freezed()
abstract class ClarificationAnswer with _$ClarificationAnswer {
  const factory ClarificationAnswer({
    /// for a <code>PICK</code> item; <code>value</code> for a <code>VALUE</code> item
    String? candidateId,
    String? field,
    String? value,
  }) = _ClarificationAnswer;

  factory ClarificationAnswer.fromJson(Map<String, Object?> json) => _$ClarificationAnswerFromJson(json);
}
