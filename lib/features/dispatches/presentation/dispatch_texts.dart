import '../../../core/api/generated/models/audit_summary.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/value_text.dart';
import '../data/dispatch_repository.dart';

String dispatchStatusLabel(AppLocalizations l10n, String? status) => switch (status) {
  DispatchStatus.draft => l10n.orderStatusDraft,
  DispatchStatus.confirmed => l10n.dispatchStatusDispatched,
  DispatchStatus.reversed => l10n.dispatchStatusReversed,
  DispatchStatus.cancelled => l10n.orderStatusCancelled,
  _ => status ?? '',
};

StatusTone dispatchStatusTone(String? status) => switch (status) {
  DispatchStatus.draft => StatusTone.neutral,
  DispatchStatus.confirmed => StatusTone.success,
  DispatchStatus.reversed => StatusTone.warning,
  DispatchStatus.cancelled => StatusTone.danger,
  _ => StatusTone.neutral,
};

/// The dispatch's name: its number once confirmed, otherwise "Dispatch draft".
String dispatchTitle(AppLocalizations l10n, String? number) => number ?? l10n.orderDispatchDraft;

String dispatchCancelReasonLabel(AppLocalizations l10n, String? reason) => switch (reason) {
  DispatchCancelReason.notNeeded => l10n.dispatchReasonNotNeeded,
  DispatchCancelReason.duplicate => l10n.dispatchReasonDuplicate,
  DispatchCancelReason.wrongDetails => l10n.dispatchReasonWrongDetails,
  DispatchCancelReason.outOfStock => l10n.orderReasonOutOfStock,
  DispatchCancelReason.other => l10n.orderReasonOther,
  _ => reason ?? '',
};

String reversalReasonLabel(AppLocalizations l10n, String? reason) => switch (reason) {
  ReversalReason.wrongEntry => l10n.reversalReasonWrongEntry,
  ReversalReason.wrongCustomer => l10n.reversalReasonWrongCustomer,
  ReversalReason.wrongQuantity => l10n.reversalReasonWrongQuantity,
  ReversalReason.notDelivered => l10n.reversalReasonNotDelivered,
  ReversalReason.other => l10n.orderReasonOther,
  _ => reason ?? '',
};

String writeOffReasonLabel(AppLocalizations l10n, String? reason) => switch (reason) {
  WriteOffReason.damaged => l10n.stockReasonDamage,
  WriteOffReason.expired => l10n.stockReasonExpiry,
  WriteOffReason.defective => l10n.writeOffDefective,
  WriteOffReason.wrongItem => l10n.writeOffWrongItem,
  WriteOffReason.other => l10n.orderReasonOther,
  _ => reason ?? '',
};

String creditNoteLabel(AppLocalizations l10n, String? decision) => switch (decision) {
  CreditNoteDecision.pending => l10n.creditNotePending,
  CreditNoteDecision.required => l10n.creditNoteRequired,
  CreditNoteDecision.notRequired => l10n.creditNoteNotRequired,
  _ => decision ?? '',
};

String returnStatusLabel(AppLocalizations l10n, String? status) => switch (status) {
  ReturnStatus.received => l10n.returnStatusReceived,
  ReturnStatus.inspected => l10n.returnStatusInspected,
  _ => status ?? '',
};

StatusTone returnStatusTone(String? status) => switch (status) {
  ReturnStatus.received => StatusTone.warning,
  ReturnStatus.inspected => StatusTone.success,
  _ => StatusTone.neutral,
};

/// The return's name: its number, or "Return" before one is known.
String returnTitle(AppLocalizations l10n, String? number) => number ?? l10n.returnDraftTitle;

/// One audit entry as "Confirmed · 6 Dec 2026". The backend names actions
/// like `dispatch.confirm`; ones the app does not know are shown as named.
String historyEntry(AppLocalizations l10n, AuditSummary entry, String locale) {
  final action = (entry.action ?? '').toUpperCase();
  final label = switch (action) {
    _ when action.contains('INSPECT') => l10n.historyInspected,
    _ when action.contains('RETURN') => l10n.historyReturnRecorded,
    _ when action.contains('REVERS') => l10n.historyReversed,
    _ when action.contains('CANCEL') => l10n.historyCancelled,
    _ when action.contains('CONFIRM') => l10n.historyConfirmed,
    _ when action.contains('UPDAT') || action.contains('EDIT') => l10n.historyEdited,
    _ when action.contains('CREAT') || action.contains('DRAFT') => l10n.historyCreated,
    _ => entry.action ?? '',
  };
  final at = entry.occurredAt;
  return at == null ? label : l10n.historyLine(label, LocalDate.fromDateTime(at.toLocal()).format(locale));
}
