// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerDetail _$CustomerDetailFromJson(Map<String, dynamic> json) =>
    _CustomerDetail(
      address: json['address'] as String?,
      aliases: (json['aliases'] as List<dynamic>?)
          ?.map((e) => CustomerAliasView.fromJson(e as Map<String, dynamic>))
          .toList(),
      contactPerson: json['contactPerson'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      createdByMembershipId: json['createdByMembershipId'] as String?,
      credit: json['credit'] == null
          ? null
          : Credit.fromJson(json['credit'] as Map<String, dynamic>),
      id: json['id'] as String?,
      name: json['name'] as String?,
      openingBalance: json['openingBalance'] == null
          ? null
          : OpeningBalance.fromJson(
              json['openingBalance'] as Map<String, dynamic>,
            ),
      phone: json['phone'] as String?,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      updatedByMembershipId: json['updatedByMembershipId'] as String?,
      username: json['username'] as String?,
      version: (json['version'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CustomerDetailToJson(_CustomerDetail instance) =>
    <String, dynamic>{
      'address': instance.address,
      'aliases': instance.aliases,
      'contactPerson': instance.contactPerson,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdByMembershipId': instance.createdByMembershipId,
      'credit': instance.credit,
      'id': instance.id,
      'name': instance.name,
      'openingBalance': instance.openingBalance,
      'phone': instance.phone,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'updatedByMembershipId': instance.updatedByMembershipId,
      'username': instance.username,
      'version': instance.version,
    };
