// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reverse_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReverseRequest _$ReverseRequestFromJson(Map<String, dynamic> json) =>
    _ReverseRequest(
      lines: (json['lines'] as List<dynamic>?)
          ?.map((e) => ReverseLineRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      note: json['note'] as String?,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$ReverseRequestToJson(_ReverseRequest instance) =>
    <String, dynamic>{
      'lines': instance.lines,
      'note': instance.note,
      'reason': instance.reason,
    };
