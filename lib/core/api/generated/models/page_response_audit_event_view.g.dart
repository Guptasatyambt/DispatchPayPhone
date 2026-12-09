// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_audit_event_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PageResponseAuditEventView _$PageResponseAuditEventViewFromJson(Map<String, dynamic> json) =>
    _PageResponseAuditEventView(
      items: (json['items'] as List<dynamic>?)?.map((e) => AuditEventView.fromJson(e as Map<String, dynamic>)).toList(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
      totalElements: (json['totalElements'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PageResponseAuditEventViewToJson(_PageResponseAuditEventView instance) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'size': instance.size,
  'totalElements': instance.totalElements,
  'totalPages': instance.totalPages,
};
