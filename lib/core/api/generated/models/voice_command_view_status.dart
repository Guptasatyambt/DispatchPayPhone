// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum VoiceCommandViewStatus {
  @JsonValue('RECEIVED')
  received('RECEIVED'),
  @JsonValue('NEEDS_CLARIFICATION')
  needsClarification('NEEDS_CLARIFICATION'),
  @JsonValue('READY_TO_CONFIRM')
  readyToConfirm('READY_TO_CONFIRM'),
  @JsonValue('ANSWERED')
  answered('ANSWERED'),
  @JsonValue('NEEDS_SPLIT')
  needsSplit('NEEDS_SPLIT'),
  @JsonValue('UNSUPPORTED')
  unsupported('UNSUPPORTED'),
  @JsonValue('FAILED')
  failed('FAILED'),
  @JsonValue('EXECUTED')
  executed('EXECUTED'),
  @JsonValue('CANCELLED')
  cancelled('CANCELLED'),
  @JsonValue('EXPIRED')
  expired('EXPIRED'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const VoiceCommandViewStatus(this.json);

  factory VoiceCommandViewStatus.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;
  String toJson() {
    final value = json;
    if (value == null) {
      throw StateError(
        'Cannot convert enum value with null JSON representation to String. '
        'This usually happens for \$unknown or @JsonValue(null) entries.',
      );
    }
    return value as String;
  }

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<VoiceCommandViewStatus> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
