// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clarify_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClarifyRequest _$ClarifyRequestFromJson(Map<String, dynamic> json) => _ClarifyRequest(
  answers: (json['answers'] as List<dynamic>?)
      ?.map((e) => ClarificationAnswer.fromJson(e as Map<String, dynamic>))
      .toList(),
  revision: (json['revision'] as num?)?.toInt(),
);

Map<String, dynamic> _$ClarifyRequestToJson(_ClarifyRequest instance) => <String, dynamic>{
  'answers': instance.answers,
  'revision': instance.revision,
};
