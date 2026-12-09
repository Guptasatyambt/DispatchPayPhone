// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dispatch_cancel_request.freezed.dart';
part 'dispatch_cancel_request.g.dart';

@Freezed()
abstract class DispatchCancelRequest with _$DispatchCancelRequest {
  const factory DispatchCancelRequest({
    String? note,

    /// one of {@link DispatchCancelReason DispatchCancelReason}; <code>OTHER</code> needs a note
    String? reason,
  }) = _DispatchCancelRequest;
  
  factory DispatchCancelRequest.fromJson(Map<String, Object?> json) => _$DispatchCancelRequestFromJson(json);
}
