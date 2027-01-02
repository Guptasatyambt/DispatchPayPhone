// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum PermissionsResponsePermissions {
  @JsonValue('AUDIT_READ')
  auditRead('AUDIT_READ'),
  @JsonValue('GODOWN_MANAGE')
  godownManage('GODOWN_MANAGE'),
  @JsonValue('PRODUCT_READ')
  productRead('PRODUCT_READ'),
  @JsonValue('PRODUCT_MANAGE')
  productManage('PRODUCT_MANAGE'),
  @JsonValue('PRODUCT_COST_READ')
  productCostRead('PRODUCT_COST_READ'),
  @JsonValue('CUSTOMER_READ')
  customerRead('CUSTOMER_READ'),
  @JsonValue('CUSTOMER_MANAGE')
  customerManage('CUSTOMER_MANAGE'),
  @JsonValue('CUSTOMER_RECEIVABLES_READ')
  customerReceivablesRead('CUSTOMER_RECEIVABLES_READ'),
  @JsonValue('IMPORT_MANAGE')
  importManage('IMPORT_MANAGE'),
  @JsonValue('STOCK_READ')
  stockRead('STOCK_READ'),
  @JsonValue('STOCK_INWARD')
  stockInward('STOCK_INWARD'),
  @JsonValue('STOCK_ADJUST')
  stockAdjust('STOCK_ADJUST'),
  @JsonValue('ORDER_READ')
  orderRead('ORDER_READ'),
  @JsonValue('ORDER_CREATE')
  orderCreate('ORDER_CREATE'),
  @JsonValue('ORDER_EDIT')
  orderEdit('ORDER_EDIT'),
  @JsonValue('ORDER_CONFIRM')
  orderConfirm('ORDER_CONFIRM'),
  @JsonValue('ORDER_CANCEL')
  orderCancel('ORDER_CANCEL'),
  @JsonValue('DISPATCH_READ')
  dispatchRead('DISPATCH_READ'),
  @JsonValue('DISPATCH_CREATE')
  dispatchCreate('DISPATCH_CREATE'),
  @JsonValue('DISPATCH_EDIT')
  dispatchEdit('DISPATCH_EDIT'),
  @JsonValue('DISPATCH_CONFIRM')
  dispatchConfirm('DISPATCH_CONFIRM'),
  @JsonValue('DISPATCH_CANCEL')
  dispatchCancel('DISPATCH_CANCEL'),
  @JsonValue('DISPATCH_REVERSE')
  dispatchReverse('DISPATCH_REVERSE'),
  @JsonValue('RETURN_RECORD')
  returnRecord('RETURN_RECORD'),
  @JsonValue('INVOICE_READ')
  invoiceRead('INVOICE_READ'),
  @JsonValue('INVOICE_MANAGE')
  invoiceManage('INVOICE_MANAGE'),
  @JsonValue('RECEIVABLE_ADJUST')
  receivableAdjust('RECEIVABLE_ADJUST'),
  @JsonValue('PAYMENT_READ')
  paymentRead('PAYMENT_READ'),
  @JsonValue('PAYMENT_CLAIM_SUBMIT')
  paymentClaimSubmit('PAYMENT_CLAIM_SUBMIT'),
  @JsonValue('CASH_RECEIPT_RECORD')
  cashReceiptRecord('CASH_RECEIPT_RECORD'),
  @JsonValue('CASH_RECEIPT_REVERSE')
  cashReceiptReverse('CASH_RECEIPT_REVERSE'),
  @JsonValue('CHEQUE_MANAGE')
  chequeManage('CHEQUE_MANAGE'),
  @JsonValue('STATEMENT_IMPORT')
  statementImport('STATEMENT_IMPORT'),
  @JsonValue('ALLOCATION_MANAGE')
  allocationManage('ALLOCATION_MANAGE'),
  @JsonValue('VOICE_COMMAND_USE')
  voiceCommandUse('VOICE_COMMAND_USE'),
  @JsonValue('REPORT_READ')
  reportRead('REPORT_READ'),
  @JsonValue('EXPORT_CREATE')
  exportCreate('EXPORT_CREATE'),
  @JsonValue('REMINDER_MANAGE')
  reminderManage('REMINDER_MANAGE'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const PermissionsResponsePermissions(this.json);

  factory PermissionsResponsePermissions.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;
  String toJson() {
    final value = json;
    if (value == null) {
      throw StateError(
        'Cannot convert enum value with null JSON representation to String. '
        'This usually happens for \$unknown or @JsonValue(null) entries.',
      );
    }
    return value as String;
  }

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<PermissionsResponsePermissions> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
