// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'row_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RowView _$RowViewFromJson(Map<String, dynamic> json) => _RowView(
  errors: (json['errors'] as List<dynamic>?)
      ?.map((e) => RowError.fromJson(e as Map<String, dynamic>))
      .toList(),
  resourceId: json['resourceId'] as String?,
  rowNumber: (json['rowNumber'] as num?)?.toInt(),
  values: (json['values'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
);

Map<String, dynamic> _$RowViewToJson(_RowView instance) => <String, dynamic>{
  'errors': instance.errors,
  'resourceId': instance.resourceId,
  'rowNumber': instance.rowNumber,
  'values': instance.values,
};
