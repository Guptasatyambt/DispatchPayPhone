// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'quantity_request.dart';

part 'dispatch_draft_request.freezed.dart';
part 'dispatch_draft_request.g.dart';

@Freezed()
abstract class DispatchDraftRequest with _$DispatchDraftRequest {
  const factory DispatchDraftRequest({
    /// quantities to dispatch; every remaining quantity when omitted
    List<QuantityRequest>? lines,
    String? note,
  }) = _DispatchDraftRequest;
  
  factory DispatchDraftRequest.fromJson(Map<String, Object?> json) => _$DispatchDraftRequestFromJson(json);
}
