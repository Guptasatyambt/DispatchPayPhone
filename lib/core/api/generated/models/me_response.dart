// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'membership_summary.dart';

part 'me_response.freezed.dart';
part 'me_response.g.dart';

@Freezed()
abstract class MeResponse with _$MeResponse {
  const factory MeResponse({
    String? email,
    List<MembershipSummary>? memberships,

    /// the profile mobile (E.164), not verified; null until added
    String? mobile,

    /// false until a mobile is added; business use is refused until then
    bool? profileComplete,
    String? userId,
  }) = _MeResponse;
  
  factory MeResponse.fromJson(Map<String, Object?> json) => _$MeResponseFromJson(json);
}
