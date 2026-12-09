// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dispatch_link_view.freezed.dart';
part 'dispatch_link_view.g.dart';

@Freezed()
abstract class DispatchLinkView with _$DispatchLinkView {
  const factory DispatchLinkView({
    String? dispatchId,
    String? dispatchNumber,
    DateTime? linkedAt,
    String? linkedByMembershipId,
  }) = _DispatchLinkView;
  
  factory DispatchLinkView.fromJson(Map<String, Object?> json) => _$DispatchLinkViewFromJson(json);
}
