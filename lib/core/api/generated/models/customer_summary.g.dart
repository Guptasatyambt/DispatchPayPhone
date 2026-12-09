// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerSummary _$CustomerSummaryFromJson(Map<String, dynamic> json) =>
    _CustomerSummary(
      contactPerson: json['contactPerson'] as String?,
      id: json['id'] as String?,
      matchedAliases: (json['matchedAliases'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      username: json['username'] as String?,
    );

Map<String, dynamic> _$CustomerSummaryToJson(_CustomerSummary instance) =>
    <String, dynamic>{
      'contactPerson': instance.contactPerson,
      'id': instance.id,
      'matchedAliases': instance.matchedAliases,
      'name': instance.name,
      'phone': instance.phone,
      'username': instance.username,
    };
