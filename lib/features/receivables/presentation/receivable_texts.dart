import '../../../core/l10n/l10n.dart';
import '../../../core/ui/value_text.dart';
import '../data/receivables_repository.dart';

/// The invoice's name: its number, or "Opening balance" for one kept as an invoice.
String invoiceTitle(AppLocalizations l10n, String? number, String? kind) =>
    number ?? (kind == InvoiceKind.openingBalance ? l10n.customerOpeningBalance : l10n.creditInvoice);

/// The invoice's state, most pressing first: needs prices, needs review,
/// overdue, open or settled.
(String, StatusTone) invoiceState(AppLocalizations l10n, {String? status, bool? overdue, String? reviewStatus}) {
  if (status == InvoiceStatus.pricePending) return (l10n.invoicesFilterPricePending, StatusTone.warning);
  if (reviewStatus == ReviewStatus.needsReview) return (l10n.invoicesFilterReview, StatusTone.warning);
  if (status == InvoiceStatus.settled) return (l10n.invoicesFilterSettled, StatusTone.success);
  if (overdue ?? false) return (l10n.invoicesFilterOverdue, StatusTone.danger);
  return (l10n.invoicesFilterOpen, StatusTone.info);
}

String invoiceSourceLabel(AppLocalizations l10n, String? source) => switch (source) {
  'MANUAL' => l10n.invoiceSourceManual, // l10n-ignore
  'EXTERNAL' => l10n.invoiceSourceExternal, // l10n-ignore
  'IMPORTED' => l10n.invoiceSourceImported, // l10n-ignore
  'DISPATCH' => l10n.invoiceSourceDispatch, // l10n-ignore
  'ISSUED' => l10n.invoiceSourceIssued, // l10n-ignore
  _ => source ?? '',
};

String creditStatusLabel(AppLocalizations l10n, String? status) => switch (status) {
  CreditStatus.pending => l10n.creditsPending,
  CreditStatus.approved => l10n.creditApproved,
  CreditStatus.rejected => l10n.creditRejected,
  _ => status ?? '',
};

StatusTone creditStatusTone(String? status) => switch (status) {
  CreditStatus.pending => StatusTone.warning,
  CreditStatus.approved => StatusTone.success,
  CreditStatus.rejected => StatusTone.danger,
  _ => StatusTone.neutral,
};

String creditNoteReasonLabel(AppLocalizations l10n, String? reason) => switch (reason) {
  CreditNoteReason.salesReturn => l10n.creditReasonSalesReturn,
  CreditNoteReason.priceCorrection => l10n.creditReasonPriceCorrection,
  CreditNoteReason.qualityClaim => l10n.creditReasonQualityClaim,
  CreditNoteReason.scheme => l10n.creditReasonScheme,
  CreditNoteReason.other => l10n.orderReasonOther,
  _ => reason ?? '',
};

String adjustmentTypeLabel(AppLocalizations l10n, String? type) => switch (type) {
  AdjustmentType.tds => l10n.adjustmentTds,
  AdjustmentType.discount => l10n.orderDiscount,
  AdjustmentType.writeOff => l10n.adjustmentWriteOff,
  AdjustmentType.roundOff => l10n.adjustmentRoundOff,
  _ => type ?? '',
};

/// What a credit is for: a credit note's reason or an adjustment's type.
String creditTypeLabel(AppLocalizations l10n, CreditKind? kind, String? type) =>
    kind == CreditKind.adjustment ? adjustmentTypeLabel(l10n, type) : creditNoteReasonLabel(l10n, type);

/// A credit's name: its number, or what kind it is before one is known.
String creditTitle(AppLocalizations l10n, CreditKind? kind, String? number) =>
    number ?? (kind == CreditKind.adjustment ? l10n.adjustmentsTab : l10n.creditNote);

/// A statement entry's kind: `OPENING_BALANCE`, `INVOICE`, `CREDIT_NOTE` or `ADJUSTMENT_<type>`.
/// Whether a statement entry is money received (or its reversal); its id is
/// then the cash receipt, cheque or bank credit.
bool isReceiptEntry(String? type) => type != null && (type.endsWith('_RECEIPT') || type.endsWith('_RECEIPT_REVERSAL'));

String statementTypeLabel(AppLocalizations l10n, String? type) {
  const adjustment = 'ADJUSTMENT_'; // l10n-ignore
  return switch (type) {
    InvoiceKind.openingBalance => l10n.customerOpeningBalance,
    InvoiceKind.invoice => l10n.creditInvoice,
    'CREDIT_NOTE' => l10n.creditNote, // l10n-ignore
    'CASH_RECEIPT' => l10n.paySourceCash, // l10n-ignore
    'CHEQUE_RECEIPT' => l10n.statementCheque, // l10n-ignore
    'BANK_CREDIT_RECEIPT' => l10n.paySourceBank, // l10n-ignore
    final t? when t.endsWith('_RECEIPT_REVERSAL') => l10n.statementReceiptReversed,
    final t? when t.startsWith(adjustment) => l10n.statementAdjustment(
      adjustmentTypeLabel(l10n, t.substring(adjustment.length)),
    ),
    _ => type ?? '',
  };
}
