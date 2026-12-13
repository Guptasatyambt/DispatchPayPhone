import '../../../core/l10n/l10n.dart';
import '../../../core/ui/value_text.dart';
import '../data/payments_repository.dart';

String methodLabel(AppLocalizations l10n, String? method) => switch (method) {
  PaymentMethod.upi => l10n.payMethodUpi,
  PaymentMethod.bankTransfer => l10n.payMethodBankTransfer,
  PaymentMethod.cheque => l10n.payMethodCheque,
  PaymentMethod.cash => l10n.payMethodCash,
  PaymentMethod.other => l10n.payMethodOther,
  _ => method ?? '',
};

/// A claim is the customer's word only: "Claimed" never reads as paid.
(String, StatusTone) claimState(AppLocalizations l10n, String? status) => switch (status) {
  ClaimStatus.submitted => (l10n.claimStatusSubmitted, StatusTone.warning),
  ClaimStatus.received => (l10n.claimStatusReceived, StatusTone.success),
  ClaimStatus.withdrawn => (l10n.claimStatusWithdrawn, StatusTone.neutral),
  _ => (status ?? '', StatusTone.neutral),
};

(String, StatusTone) proofState(AppLocalizations l10n, String? status) => switch (status) {
  ProofStatus.awaitingUpload => (l10n.proofStatusAwaitingUpload, StatusTone.warning),
  ProofStatus.pendingScan => (l10n.proofStatusPendingScan, StatusTone.info),
  ProofStatus.available => (l10n.proofStatusAvailable, StatusTone.success),
  ProofStatus.rejected => (l10n.proofStatusRejected, StatusTone.danger),
  ProofStatus.expired => (l10n.proofStatusExpired, StatusTone.neutral),
  _ => (status ?? '', StatusTone.neutral),
};

(String, StatusTone) receiptState(AppLocalizations l10n, String? status) => switch (status) {
  ReceiptStatus.settled => (l10n.cashStatusSettled, StatusTone.success),
  ReceiptStatus.reversed => (l10n.cashStatusReversed, StatusTone.danger),
  _ => (status ?? '', StatusTone.neutral),
};

(String, StatusTone) chequeState(AppLocalizations l10n, String? status) => switch (status) {
  ChequeStatus.pending => (l10n.chequeStatusPending, StatusTone.warning),
  ChequeStatus.cleared => (l10n.chequeStatusCleared, StatusTone.success),
  ChequeStatus.returned => (l10n.chequeStatusReturned, StatusTone.danger),
  _ => (status ?? '', StatusTone.neutral),
};

(String, StatusTone) bankCreditState(AppLocalizations l10n, String? status) => switch (status) {
  BankCreditStatus.needsReview => (l10n.bankCreditNeedsReview, StatusTone.warning),
  BankCreditStatus.unassigned => (l10n.bankCreditUnassigned, StatusTone.info),
  BankCreditStatus.assigned => (l10n.bankCreditAssigned, StatusTone.success),
  BankCreditStatus.linked => (l10n.bankCreditLinked, StatusTone.success),
  BankCreditStatus.duplicate => (l10n.bankCreditDuplicate, StatusTone.neutral),
  _ => (status ?? '', StatusTone.neutral),
};

String sourceLabel(AppLocalizations l10n, String? source) => switch (source) {
  PaymentSource.cash => l10n.paySourceCash,
  PaymentSource.cheque => l10n.paySourceCheque,
  PaymentSource.bankCredit => l10n.paySourceBank,
  _ => source ?? '',
};

/// Whether the money is backed by more than a claim.
(String, StatusTone) evidenceState(AppLocalizations l10n, String? status) => switch (status) {
  EvidenceStatus.verified => (l10n.payEvidenceVerified, StatusTone.success),
  EvidenceStatus.claimed => (l10n.payEvidenceClaimed, StatusTone.warning),
  EvidenceStatus.none => (l10n.payEvidenceNone, StatusTone.neutral),
  _ => (status ?? '', StatusTone.neutral),
};

/// Whether the money arrived.
(String, StatusTone) captureState(AppLocalizations l10n, String? status) => switch (status) {
  CaptureStatus.received => (l10n.payCaptureReceived, StatusTone.success),
  CaptureStatus.pendingClearance => (l10n.payCapturePending, StatusTone.warning),
  CaptureStatus.cleared => (l10n.payCaptureCleared, StatusTone.success),
  CaptureStatus.returned => (l10n.payCaptureReturned, StatusTone.danger),
  _ => (status ?? '', StatusTone.neutral),
};

/// Whether it lowered what the customer owes.
(String, StatusTone) settlementState(AppLocalizations l10n, String? status) => switch (status) {
  SettlementStatus.settled => (l10n.paySettled, StatusTone.success),
  SettlementStatus.unsettled => (l10n.payUnsettled, StatusTone.warning),
  SettlementStatus.reversed => (l10n.payReversed, StatusTone.danger),
  _ => (status ?? '', StatusTone.neutral),
};

/// How much of it is applied to invoices.
(String, StatusTone) allocationState(AppLocalizations l10n, String? status) => switch (status) {
  AllocationStatus.full => (l10n.payAllocatedFull, StatusTone.success),
  AllocationStatus.partial => (l10n.payAllocatedPartial, StatusTone.info),
  AllocationStatus.unallocated => (l10n.payAllocatedNone, StatusTone.neutral),
  _ => (status ?? '', StatusTone.neutral),
};

/// A bank account as "Name · ••1234".
String accountLabel(AppLocalizations l10n, String? name, String? last4) =>
    last4 == null || last4.isEmpty ? name ?? '' : l10n.bankAccountLabel(name ?? '', last4);
