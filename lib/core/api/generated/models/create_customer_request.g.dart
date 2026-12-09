// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_customer_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateCustomerRequest _$CreateCustomerRequestFromJson(
  Map<String, dynamic> json,
) => _CreateCustomerRequest(
  name: json['name'] as String,
  username: json['username'] as String,
  address: json['address'] as String?,
  contactPerson: json['contactPerson'] as String?,
  creditLimit: (json['creditLimit'] as num?)?.toInt(),
  openingBalance: json['openingBalance'] == null
      ? null
      : CustomerOpeningBalanceRequest.fromJson(
          json['openingBalance'] as Map<String, dynamic>,
        ),
  paymentTermsDays: (json['paymentTermsDays'] as num?)?.toInt(),
  phone: json['phone'] as String?,
);

Map<String, dynamic> _$CreateCustomerRequestToJson(
  _CreateCustomerRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'username': instance.username,
  'address': instance.address,
  'contactPerson': instance.contactPerson,
  'creditLimit': instance.creditLimit,
  'openingBalance': instance.openingBalance,
  'paymentTermsDays': instance.paymentTermsDays,
  'phone': instance.phone,
};
