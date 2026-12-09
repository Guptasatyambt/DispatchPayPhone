// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'movement_actor.freezed.dart';
part 'movement_actor.g.dart';

/// <code>USER</code> with the member, or <code>SYSTEM</code> for background work (see the initiator).
@Freezed()
abstract class MovementActor with _$MovementActor {
  const factory MovementActor({
    String? membershipId,
    String? type,
  }) = _MovementActor;
  
  factory MovementActor.fromJson(Map<String, Object?> json) => _$MovementActorFromJson(json);
}
