// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'dispatch_line_request.dart';

part 'create_dispatch_request.freezed.dart';
part 'create_dispatch_request.g.dart';

@Freezed()
abstract class CreateDispatchRequest with _$CreateDispatchRequest {
  const factory CreateDispatchRequest({
    String? customerId,
    String? dispatchDate,
    String? driverName,
    String? driverPhone,
    String? godownId,
    String? id,
    List<DispatchLineRequest>? lines,
    String? note,

    /// fulfils that confirmed order: customer and godown are the order's, and omitted.
    ///                 lines mean every remaining quantity.
    String? orderId,
    String? transportReference,
    String? vehicleNumber,
  }) = _CreateDispatchRequest;

  factory CreateDispatchRequest.fromJson(Map<String, Object?> json) => _$CreateDispatchRequestFromJson(json);
}
