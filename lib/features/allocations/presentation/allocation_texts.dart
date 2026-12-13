import '../../../core/l10n/l10n.dart';
import '../../../core/ui/value_text.dart';
import '../data/allocations_repository.dart';

/// A rule that proposed an invoice, in plain words.
String ruleLabel(AppLocalizations l10n, String? rule) => switch (rule) {
  MatchRule.claimHint => l10n.matchRuleClaimHint,
  MatchRule.invoiceReference => l10n.matchRuleInvoiceReference,
  MatchRule.oldestOpen => l10n.matchRuleOldestOpen,
  MatchRule.amountEqual => l10n.matchRuleAmountEqual,
  _ => rule ?? '',
};

/// A weak suggestion (an equal amount alone) is never presented as a match.
(String, StatusTone) strengthState(AppLocalizations l10n, String? strength) => switch (strength) {
  MatchStrength.strong => (l10n.matchStrong, StatusTone.success),
  MatchStrength.weak => (l10n.matchWeak, StatusTone.warning),
  _ => (strength ?? '', StatusTone.neutral),
};

(String, StatusTone) allocationStatusState(AppLocalizations l10n, String? status) => switch (status) {
  AllocationState.active => (l10n.allocationActive, StatusTone.success),
  AllocationState.reversed => (l10n.payReversed, StatusTone.neutral),
  _ => (status ?? '', StatusTone.neutral),
};

/// How an allocation was made.
String allocationSourceLabel(AppLocalizations l10n, String? source) => switch (source) {
  'RECEIPT' => l10n.allocationSourceReceipt, // l10n-ignore
  'MANUAL' => l10n.allocationSourceManual, // l10n-ignore
  'MATCHING' => l10n.allocationSourceMatching, // l10n-ignore
  _ => source ?? '',
};

String advanceTypeLabel(AppLocalizations l10n, String? type) => switch (type) {
  AdvanceType.payment => l10n.advanceTypePayment,
  AdvanceType.creditNote => l10n.creditNote,
  _ => type ?? '',
};
