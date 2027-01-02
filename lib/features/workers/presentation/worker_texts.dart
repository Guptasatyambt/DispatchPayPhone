import '../../../core/l10n/l10n.dart';
import '../../../core/ui/value_text.dart';
import '../data/permission_catalog.dart';
import '../data/worker_repository.dart';

extension PermissionGroupText on PermissionGroup {
  String label(AppLocalizations l10n) => switch (this) {
    PermissionGroup.masterData => l10n.permGroupMasterData,
    PermissionGroup.stock => l10n.permGroupStock,
    PermissionGroup.orders => l10n.permGroupOrders,
    PermissionGroup.dispatch => l10n.permGroupDispatch,
    PermissionGroup.receivables => l10n.permGroupReceivables,
    PermissionGroup.payments => l10n.permGroupPayments,
    PermissionGroup.other => l10n.permGroupOther,
  };
}

/// What a permission lets a worker do, in the app's language.
String permissionLabel(AppLocalizations l10n, String code) => switch (code) {
  'PRODUCT_READ' => l10n.permProductRead,
  'PRODUCT_MANAGE' => l10n.permProductManage,
  'PRODUCT_COST_READ' => l10n.permProductCostRead,
  'CUSTOMER_READ' => l10n.permCustomerRead,
  'CUSTOMER_MANAGE' => l10n.permCustomerManage,
  'CUSTOMER_RECEIVABLES_READ' => l10n.permCustomerReceivablesRead,
  'GODOWN_MANAGE' => l10n.permGodownManage,
  'IMPORT_MANAGE' => l10n.permImportManage,
  'STOCK_READ' => l10n.permStockRead,
  'STOCK_INWARD' => l10n.permStockInward,
  'STOCK_ADJUST' => l10n.permStockAdjust,
  'ORDER_READ' => l10n.permOrderRead,
  'ORDER_CREATE' => l10n.permOrderCreate,
  'ORDER_EDIT' => l10n.permOrderEdit,
  'ORDER_CONFIRM' => l10n.permOrderConfirm,
  'ORDER_CANCEL' => l10n.permOrderCancel,
  'DISPATCH_READ' => l10n.permDispatchRead,
  'DISPATCH_CREATE' => l10n.permDispatchCreate,
  'DISPATCH_EDIT' => l10n.permDispatchEdit,
  'DISPATCH_CONFIRM' => l10n.permDispatchConfirm,
  'DISPATCH_CANCEL' => l10n.permDispatchCancel,
  'DISPATCH_REVERSE' => l10n.permDispatchReverse,
  'RETURN_RECORD' => l10n.permReturnRecord,
  'INVOICE_READ' => l10n.permInvoiceRead,
  'INVOICE_MANAGE' => l10n.permInvoiceManage,
  'RECEIVABLE_ADJUST' => l10n.permReceivableAdjust,
  'PAYMENT_READ' => l10n.permPaymentRead,
  'PAYMENT_CLAIM_SUBMIT' => l10n.permPaymentClaimSubmit,
  'CASH_RECEIPT_RECORD' => l10n.permCashReceiptRecord,
  'CASH_RECEIPT_REVERSE' => l10n.permCashReceiptReverse,
  'CHEQUE_MANAGE' => l10n.permChequeManage,
  'STATEMENT_IMPORT' => l10n.permStatementImport,
  'ALLOCATION_MANAGE' => l10n.permAllocationManage,
  'AUDIT_READ' => l10n.permAuditRead,
  'REPORT_READ' => l10n.permReportRead,
  'EXPORT_CREATE' => l10n.permExportCreate,
  'REMINDER_MANAGE' => l10n.permReminderManage,
  'VOICE_COMMAND_USE' => l10n.permVoiceCommandUse,
  _ => code,
};

String workerStatusLabel(AppLocalizations l10n, String? status) => switch (status) {
  workerActive => l10n.workerStatusActive,
  workerSuspended => l10n.workerStatusSuspended,
  _ => status ?? '',
};

StatusTone workerStatusTone(String? status) => switch (status) {
  workerActive => StatusTone.success,
  workerSuspended => StatusTone.danger,
  _ => StatusTone.neutral,
};
