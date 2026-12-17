// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BatchResult _$BatchResultFromJson(Map<String, dynamic> json) => _BatchResult(
  receivedAt: json['receivedAt'] == null ? null : DateTime.parse(json['receivedAt'] as String),
  results: (json['results'] as List<dynamic>?)?.map((e) => CommandResult.fromJson(e as Map<String, dynamic>)).toList(),
);

Map<String, dynamic> _$BatchResultToJson(_BatchResult instance) => <String, dynamic>{
  'receivedAt': instance.receivedAt?.toIso8601String(),
  'results': instance.results,
};
