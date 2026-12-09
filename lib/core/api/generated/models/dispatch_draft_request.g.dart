// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_draft_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DispatchDraftRequest _$DispatchDraftRequestFromJson(
  Map<String, dynamic> json,
) => _DispatchDraftRequest(
  lines: (json['lines'] as List<dynamic>?)
      ?.map((e) => QuantityRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  note: json['note'] as String?,
);

Map<String, dynamic> _$DispatchDraftRequestToJson(
  _DispatchDraftRequest instance,
) => <String, dynamic>{'lines': instance.lines, 'note': instance.note};
