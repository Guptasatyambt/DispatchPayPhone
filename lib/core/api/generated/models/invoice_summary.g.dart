// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvoiceSummary _$InvoiceSummaryFromJson(Map<String, dynamic> json) =>
    _InvoiceSummary(
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      customer: json['customer'] == null
          ? null
          : InvoiceCustomerView.fromJson(
              json['customer'] as Map<String, dynamic>,
            ),
      dueDate: json['dueDate'] as String?,
      id: json['id'] as String?,
      invoiceDate: json['invoiceDate'] as String?,
      kind: json['kind'] == null
          ? null
          : InvoiceSummaryKind.fromJson(json['kind'] as String),
      number: json['number'] as String?,
      outstandingAmount: (json['outstandingAmount'] as num?)?.toInt(),
      overdue: json['overdue'] as bool?,
      reviewStatus: json['reviewStatus'] == null
          ? null
          : InvoiceSummaryReviewStatus.fromJson(json['reviewStatus'] as String),
      status: json['status'] == null
          ? null
          : InvoiceSummaryStatus.fromJson(json['status'] as String),
      totalAmount: (json['totalAmount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$InvoiceSummaryToJson(_InvoiceSummary instance) =>
    <String, dynamic>{
      'createdAt': instance.createdAt?.toIso8601String(),
      'customer': instance.customer,
      'dueDate': instance.dueDate,
      'id': instance.id,
      'invoiceDate': instance.invoiceDate,
      'kind': instance.kind,
      'number': instance.number,
      'outstandingAmount': instance.outstandingAmount,
      'overdue': instance.overdue,
      'reviewStatus': instance.reviewStatus,
      'status': instance.status,
      'totalAmount': instance.totalAmount,
    };
