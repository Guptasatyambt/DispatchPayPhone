// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvoiceView _$InvoiceViewFromJson(Map<String, dynamic> json) => _InvoiceView(
  adjustedAmount: (json['adjustedAmount'] as num?)?.toInt(),
  allocatedAmount: (json['allocatedAmount'] as num?)?.toInt(),
  charges: (json['charges'] as List<dynamic>?)
      ?.map((e) => InvoiceChargeView.fromJson(e as Map<String, dynamic>))
      .toList(),
  chargesAmount: (json['chargesAmount'] as num?)?.toInt(),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  createdByMembershipId: json['createdByMembershipId'] as String?,
  creditedAmount: (json['creditedAmount'] as num?)?.toInt(),
  credits: (json['credits'] as List<dynamic>?)?.map((e) => CreditRef.fromJson(e as Map<String, dynamic>)).toList(),
  customer: json['customer'] == null ? null : InvoiceCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  discountAmount: (json['discountAmount'] as num?)?.toInt(),
  dispatches: (json['dispatches'] as List<dynamic>?)
      ?.map((e) => DispatchLinkView.fromJson(e as Map<String, dynamic>))
      .toList(),
  dueDate: json['dueDate'] as String?,
  goodsAmount: (json['goodsAmount'] as num?)?.toInt(),
  id: json['id'] as String?,
  invoiceDate: json['invoiceDate'] as String?,
  kind: json['kind'] == null ? null : InvoiceViewKind.fromJson(json['kind'] as String),
  lines: (json['lines'] as List<dynamic>?)?.map((e) => InvoiceLineView.fromJson(e as Map<String, dynamic>)).toList(),
  note: json['note'] as String?,
  number: json['number'] as String?,
  outstandingAmount: (json['outstandingAmount'] as num?)?.toInt(),
  overdue: json['overdue'] as bool?,
  reviewNote: json['reviewNote'] as String?,
  reviewStatus: json['reviewStatus'] == null ? null : InvoiceViewReviewStatus.fromJson(json['reviewStatus'] as String),
  source: json['source'] == null ? null : InvoiceViewSource.fromJson(json['source'] as String),
  status: json['status'] == null ? null : InvoiceViewStatus.fromJson(json['status'] as String),
  taxAmount: (json['taxAmount'] as num?)?.toInt(),
  totalAmount: (json['totalAmount'] as num?)?.toInt(),
  unpricedLines: (json['unpricedLines'] as num?)?.toInt(),
  updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$InvoiceViewToJson(_InvoiceView instance) => <String, dynamic>{
  'adjustedAmount': instance.adjustedAmount,
  'allocatedAmount': instance.allocatedAmount,
  'charges': instance.charges,
  'chargesAmount': instance.chargesAmount,
  'createdAt': instance.createdAt?.toIso8601String(),
  'createdByMembershipId': instance.createdByMembershipId,
  'creditedAmount': instance.creditedAmount,
  'credits': instance.credits,
  'customer': instance.customer,
  'discountAmount': instance.discountAmount,
  'dispatches': instance.dispatches,
  'dueDate': instance.dueDate,
  'goodsAmount': instance.goodsAmount,
  'id': instance.id,
  'invoiceDate': instance.invoiceDate,
  'kind': instance.kind,
  'lines': instance.lines,
  'note': instance.note,
  'number': instance.number,
  'outstandingAmount': instance.outstandingAmount,
  'overdue': instance.overdue,
  'reviewNote': instance.reviewNote,
  'reviewStatus': instance.reviewStatus,
  'source': instance.source,
  'status': instance.status,
  'taxAmount': instance.taxAmount,
  'totalAmount': instance.totalAmount,
  'unpricedLines': instance.unpricedLines,
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'version': instance.version,
};
