// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_link_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DispatchLinkView _$DispatchLinkViewFromJson(Map<String, dynamic> json) =>
    _DispatchLinkView(
      dispatchId: json['dispatchId'] as String?,
      dispatchNumber: json['dispatchNumber'] as String?,
      linkedAt: json['linkedAt'] == null
          ? null
          : DateTime.parse(json['linkedAt'] as String),
      linkedByMembershipId: json['linkedByMembershipId'] as String?,
    );

Map<String, dynamic> _$DispatchLinkViewToJson(_DispatchLinkView instance) =>
    <String, dynamic>{
      'dispatchId': instance.dispatchId,
      'dispatchNumber': instance.dispatchNumber,
      'linkedAt': instance.linkedAt?.toIso8601String(),
      'linkedByMembershipId': instance.linkedByMembershipId,
    };
