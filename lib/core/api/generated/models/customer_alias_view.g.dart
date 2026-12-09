// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_alias_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerAliasView _$CustomerAliasViewFromJson(Map<String, dynamic> json) =>
    _CustomerAliasView(
      alias: json['alias'] as String?,
      approvedAt: json['approvedAt'] == null
          ? null
          : DateTime.parse(json['approvedAt'] as String),
      approvedByMembershipId: json['approvedByMembershipId'] as String?,
      id: json['id'] as String?,
    );

Map<String, dynamic> _$CustomerAliasViewToJson(_CustomerAliasView instance) =>
    <String, dynamic>{
      'alias': instance.alias,
      'approvedAt': instance.approvedAt?.toIso8601String(),
      'approvedByMembershipId': instance.approvedByMembershipId,
      'id': instance.id,
    };
