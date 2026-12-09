// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inspect_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InspectRequest _$InspectRequestFromJson(Map<String, dynamic> json) =>
    _InspectRequest(
      version: (json['version'] as num).toInt(),
      creditNoteDecision: json['creditNoteDecision'] as String?,
      lines: (json['lines'] as List<dynamic>?)
          ?.map(
            (e) => InspectionLineRequest.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$InspectRequestToJson(_InspectRequest instance) =>
    <String, dynamic>{
      'version': instance.version,
      'creditNoteDecision': instance.creditNoteDecision,
      'lines': instance.lines,
      'note': instance.note,
    };
