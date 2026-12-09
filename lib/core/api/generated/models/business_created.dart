// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'business_created.freezed.dart';
part 'business_created.g.dart';

@Freezed()
abstract class BusinessCreated with _$BusinessCreated {
  const factory BusinessCreated({
    DateTime? createdAt,
    String? id,
    String? membershipId,
    String? name,
    String? role,
    String? status,
    String? timezone,
  }) = _BusinessCreated;
  
  factory BusinessCreated.fromJson(Map<String, Object?> json) => _$BusinessCreatedFromJson(json);
}
