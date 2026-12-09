// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'replace_conversions_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReplaceConversionsRequest _$ReplaceConversionsRequestFromJson(
  Map<String, dynamic> json,
) => _ReplaceConversionsRequest(
  conversions: (json['conversions'] as List<dynamic>)
      .map((e) => ConversionRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  version: (json['version'] as num).toInt(),
);

Map<String, dynamic> _$ReplaceConversionsRequestToJson(
  _ReplaceConversionsRequest instance,
) => <String, dynamic>{
  'conversions': instance.conversions,
  'version': instance.version,
};
