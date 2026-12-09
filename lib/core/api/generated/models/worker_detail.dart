// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'godown_scope.dart';
import 'worker_detail_permissions.dart';

part 'worker_detail.freezed.dart';
part 'worker_detail.g.dart';

@Freezed()
abstract class WorkerDetail with _$WorkerDetail {
  const factory WorkerDetail({
    String? email,
    GodownScope? godownScope,
    DateTime? joinedAt,
    String? membershipId,
    String? mobile,
    List<WorkerDetailPermissions>? permissions,
    String? status,

    /// authorization version; send it back to change this worker's access
    int? version,
  }) = _WorkerDetail;
  
  factory WorkerDetail.fromJson(Map<String, Object?> json) => _$WorkerDetailFromJson(json);
}
