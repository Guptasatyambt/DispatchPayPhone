// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_alias_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductAliasView _$ProductAliasViewFromJson(Map<String, dynamic> json) =>
    _ProductAliasView(
      alias: json['alias'] as String?,
      approvedAt: json['approvedAt'] == null
          ? null
          : DateTime.parse(json['approvedAt'] as String),
      approvedByMembershipId: json['approvedByMembershipId'] as String?,
      id: json['id'] as String?,
    );

Map<String, dynamic> _$ProductAliasViewToJson(_ProductAliasView instance) =>
    <String, dynamic>{
      'alias': instance.alias,
      'approvedAt': instance.approvedAt?.toIso8601String(),
      'approvedByMembershipId': instance.approvedByMembershipId,
      'id': instance.id,
    };
