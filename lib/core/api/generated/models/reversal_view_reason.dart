// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum ReversalViewReason {
  @JsonValue('WRONG_ENTRY')
  wrongEntry('WRONG_ENTRY'),
  @JsonValue('WRONG_CUSTOMER')
  wrongCustomer('WRONG_CUSTOMER'),
  @JsonValue('WRONG_QUANTITY')
  wrongQuantity('WRONG_QUANTITY'),
  @JsonValue('NOT_DELIVERED')
  notDelivered('NOT_DELIVERED'),
  @JsonValue('OTHER')
  other('OTHER'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const ReversalViewReason(this.json);

  factory ReversalViewReason.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;
  String toJson() {
    final value = json;
    if (value == null) {
      throw StateError('Cannot convert enum value with null JSON representation to String. '
          'This usually happens for \$unknown or @JsonValue(null) entries.');
    }
    return value as String;
  }

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<ReversalViewReason> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
