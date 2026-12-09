// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_dispatch_ref.freezed.dart';
part 'order_dispatch_ref.g.dart';

@Freezed()
abstract class OrderDispatchRef with _$OrderDispatchRef {
  const factory OrderDispatchRef({
    DateTime? createdAt,
    String? id,

    /// assigned when the dispatch is confirmed
    String? number,
    String? status,
  }) = _OrderDispatchRef;
  
  factory OrderDispatchRef.fromJson(Map<String, Object?> json) => _$OrderDispatchRefFromJson(json);
}
