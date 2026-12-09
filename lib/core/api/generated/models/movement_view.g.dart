// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movement_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MovementView _$MovementViewFromJson(Map<String, dynamic> json) =>
    _MovementView(
      actor: json['actor'] == null
          ? null
          : MovementActor.fromJson(json['actor'] as Map<String, dynamic>),
      balanceAfter: json['balanceAfter'] as String?,
      baseUnit: json['baseUnit'] as String?,
      enteredQuantity: json['enteredQuantity'] as String?,
      enteredUnit: json['enteredUnit'] as String?,
      godownId: json['godownId'] as String?,
      id: json['id'] as String?,
      initiatorMembershipId: json['initiatorMembershipId'] as String?,
      note: json['note'] as String?,
      postedAt: json['postedAt'] == null
          ? null
          : DateTime.parse(json['postedAt'] as String),
      productId: json['productId'] as String?,
      quantity: json['quantity'] as String?,
      reason: json['reason'] as String?,
      reference: json['reference'] as String?,
      sku: json['sku'] as String?,
      source: json['source'] == null
          ? null
          : MovementSource.fromJson(json['source'] as Map<String, dynamic>),
      type: json['type'] == null
          ? null
          : MovementViewType.fromJson(json['type'] as String),
      unitFactor: json['unitFactor'] as String?,
    );

Map<String, dynamic> _$MovementViewToJson(_MovementView instance) =>
    <String, dynamic>{
      'actor': instance.actor,
      'balanceAfter': instance.balanceAfter,
      'baseUnit': instance.baseUnit,
      'enteredQuantity': instance.enteredQuantity,
      'enteredUnit': instance.enteredUnit,
      'godownId': instance.godownId,
      'id': instance.id,
      'initiatorMembershipId': instance.initiatorMembershipId,
      'note': instance.note,
      'postedAt': instance.postedAt?.toIso8601String(),
      'productId': instance.productId,
      'quantity': instance.quantity,
      'reason': instance.reason,
      'reference': instance.reference,
      'sku': instance.sku,
      'source': instance.source,
      'type': instance.type,
      'unitFactor': instance.unitFactor,
    };
