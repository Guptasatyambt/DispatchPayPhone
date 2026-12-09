// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_return_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecordReturnRequest _$RecordReturnRequestFromJson(Map<String, dynamic> json) =>
    _RecordReturnRequest(
      dispatchId: json['dispatchId'] as String,
      creditNoteDecision: json['creditNoteDecision'] as String?,
      lines: (json['lines'] as List<dynamic>?)
          ?.map((e) => ReturnLineRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$RecordReturnRequestToJson(
  _RecordReturnRequest instance,
) => <String, dynamic>{
  'dispatchId': instance.dispatchId,
  'creditNoteDecision': instance.creditNoteDecision,
  'lines': instance.lines,
  'note': instance.note,
};
