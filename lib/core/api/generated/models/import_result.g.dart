// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImportResult _$ImportResultFromJson(Map<String, dynamic> json) => _ImportResult(
  credits: (json['credits'] as num?)?.toInt(),
  debits: (json['debits'] as num?)?.toInt(),
  linkedToCheques: (json['linkedToCheques'] as num?)?.toInt(),
  needsReview: (json['needsReview'] as num?)?.toInt(),
);

Map<String, dynamic> _$ImportResultToJson(_ImportResult instance) => <String, dynamic>{
  'credits': instance.credits,
  'debits': instance.debits,
  'linkedToCheques': instance.linkedToCheques,
  'needsReview': instance.needsReview,
};
